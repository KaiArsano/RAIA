# Exact independent SageMath checks for RAIA Phase 04.
# This file recomputes the finite fixtures independently of the Python script.
# It does not prove the general causal theorems.

from sage.all import QQ, prod
from itertools import product


def q(numerator, denominator):
    return QQ(numerator) / QQ(denominator)


def observed_pair(model, u):
    a = u
    y = a if model == 1 else u
    return (a, y)


def effect(model):
    values = []
    for u in (0, 1):
        y1 = 1 if model == 1 else u
        y0 = 0 if model == 1 else u
        values.append(QQ(y1 - y0))
    return sum(values, QQ(0)) / 2


for u in (0, 1):
    assert observed_pair(1, u) == observed_pair(2, u)
assert effect(1) == QQ(1)
assert effect(2) == QQ(0)
print("[PASS] observationally equivalent SCM fixture")

# Confounding example
p_x1_a1 = q(1, 2) * q(4, 5)
p_x0_a1 = q(1, 2) * q(1, 5)
p_x1_a0 = q(1, 2) * q(1, 5)
p_x0_a0 = q(1, 2) * q(4, 5)

mean_y_a1 = p_x1_a1 / (p_x1_a1 + p_x0_a1)
mean_y_a0 = p_x1_a0 / (p_x1_a0 + p_x0_a0)
# Compute intervention means directly from the structural equation Y=X.
p_x1 = q(1, 2)
mean_do_a1 = p_x1
mean_do_a0 = p_x1
causal_effect = mean_do_a1 - mean_do_a0

# Under Y=X, both treatment-specific conditional means equal x.
mean_y_a1_given_x = {x: QQ(x) for x in (0, 1)}
mean_y_a0_given_x = {x: QQ(x) for x in (0, 1)}
adjusted_effect = sum(
    (
        q(1, 2) * (mean_y_a1_given_x[x] - mean_y_a0_given_x[x])
        for x in (0, 1)
    ),
    QQ(0),
)

assert mean_y_a1 == q(4, 5)
assert mean_y_a0 == q(1, 5)
assert mean_y_a1 - mean_y_a0 == q(3, 5)
assert mean_do_a1 == mean_do_a0 == q(1, 2)
assert causal_effect == adjusted_effect == 0
assert QQ(0) < q(1, 5) < QQ(1)
assert QQ(0) < q(4, 5) < QQ(1)
print("[PASS] confounding fixture: observed difference 3/5, computed do-effect and adjusted effect 0")


def ht_score(p, y0, y1, a):
    if a == 1:
        return y1 / p
    if a == 0:
        return -y0 / (1 - p)
    raise ValueError("assignment must be binary")


for p in (q(1, 5), q(1, 3), q(1, 2), q(2, 3), q(4, 5)):
    for y0, y1 in product((QQ(0), q(1, 3), QQ(1)), repeat=2):
        expected = p * ht_score(p, y0, y1, 1) + (1 - p) * ht_score(p, y0, y1, 0)
        assert expected == y1 - y0
print("[PASS] exact Horvitz–Thompson identity")

# Exhaustive joint assignment expectation for four units
potential = (
    (QQ(0), QQ(1)),
    (q(1, 3), QQ(1)),
    (QQ(1), QQ(0)),
    (q(1, 4), q(3, 4)),
)
ps = (q(1, 3), q(1, 2), q(2, 3), q(3, 4))
n = len(potential)
target = sum((b - a for a, b in potential), QQ(0)) / n
mean_estimate = QQ(0)
mass = QQ(0)

for assignments in product((0, 1), repeat=n):
    assignment_prob = prod(ps[i] if assignments[i] else (1 - ps[i]) for i in range(n))
    estimate = sum(
        (ht_score(ps[i], potential[i][0], potential[i][1], assignments[i]) for i in range(n)),
        QQ(0),
    ) / n
    mean_estimate += assignment_prob * estimate
    mass += assignment_prob

assert mass == 1
assert mean_estimate == target
print("[PASS] exhaustive 16-assignment expected HT estimate equals SATE")

for eta in (q(1, 10), q(1, 5), q(1, 3), q(1, 2)):
    for p in (eta, (eta + (1 - eta)) / 2, 1 - eta):
        assert 1 / (p * (1 - p)) <= 1 / (eta * (1 - eta))
print("[PASS] score range-width inequality")

# Bayesian posterior odds from the likelihoods computed under each SCM.
data = ((0, 0), (1, 1), (1, 1))

def model_likelihood(model):
    result = QQ(1)
    for observed in data:
        mass = sum(
            (q(1, 2) for u in (0, 1) if observed_pair(model, u) == observed),
            QQ(0),
        )
        result *= mass
    return result

prior_one, prior_two = q(2, 5), q(3, 5)
assert prior_one > 0 and prior_two > 0 and prior_one + prior_two == 1
likelihood_one = model_likelihood(1)
likelihood_two = model_likelihood(2)
assert likelihood_one == likelihood_two == q(1, 8)
normalizer = prior_one * likelihood_one + prior_two * likelihood_two
posterior_one = prior_one * likelihood_one / normalizer
posterior_two = prior_two * likelihood_two / normalizer
assert posterior_one == prior_one
assert posterior_two == prior_two
assert posterior_one / posterior_two == prior_one / prior_two
print("[PASS] observational equivalence preserves prior odds in the posterior")

assert q(1, 100) + q(2, 100) + q(2, 100) <= q(1, 10)
print("[PASS] family-wise error allocation arithmetic")
print("All Phase 04 SageMath exact-rational checks passed.")


# Extended exact-rational checks: partial identification and predictable assignment.
observed = (q(1, 2), q(1, 2))
small_effects = (q(1, 5), q(2, 5))
large_effects = small_effects + (q(4, 5),)
assert set(small_effects).issubset(set(large_effects))
assert min(large_effects) <= min(small_effects)
assert max(large_effects) >= max(small_effects)

alpha = q(1, 10)
spent = sum((alpha / (n * (n + 1)) for n in range(1, 1001)), QQ(0))
assert spent <= alpha and spent > q(99, 1000)

potential = ((QQ(0), QQ(1)), (q(1, 4), q(3, 4)), (QQ(1), q(1, 2)))

def adaptive_p(i, history):
    if i == 0:
        return q(1, 3)
    if i == 1:
        return q(2, 3) if history[0] == 0 else q(1, 3)
    return q(1, 4) if history[-1] == 0 else q(3, 4)

n = len(potential)
target = sum((y1 - y0 for y0, y1 in potential), QQ(0)) / n
expected, mass = QQ(0), QQ(0)
for assignments in product((0, 1), repeat=n):
    probability, scores, history = QQ(1), [], ()
    for i, assignment in enumerate(assignments):
        p = adaptive_p(i, history)
        probability *= p if assignment else (1 - p)
        y0, y1 = potential[i]
        scores.append(ht_score(p, y0, y1, assignment))
        history += (assignment,)
    expected += probability * sum(scores, QQ(0)) / n
    mass += probability
assert mass == 1 and expected == target
print("[PASS] SageMath partial-identification nesting, alpha spending, and adaptive HT enumeration")


# Advanced exact SageMath checks: arbitrary-space bounded moments and a
# predictable adaptive superpopulation ATE.
records = (QQ(0), QQ(1)/2, QQ(1))
features = (lambda z: z, lambda z: z*z)
empirical = tuple(sum((f(z) for z in records), QQ(0))/len(records) for f in features)
assert empirical == (QQ(1)/2, QQ(5)/12)
candidates = {
    "M0": (QQ(1)/2, QQ(5)/12),
    "M1": (QQ(2)/5, QQ(1)/3),
    "M2": (QQ(1)/5, QQ(1)/10)
}
radius = QQ(1)/10
moment_set = {name for name,moments in candidates.items()
              if max(abs(moments[j]-empirical[j]) for j in range(2)) <= radius}
assert moment_set == {"M0", "M1"}

target_moments = (QQ(2)/5, QQ(1)/4)
observed_moments = (QQ(1)/3, QQ(1)/5)
model_moments = (QQ(3)/10, QQ(1)/6)
eps_obs = max(abs(a-b) for a,b in zip(observed_moments,target_moments))
delta_model = max(abs(a-b) for a,b in zip(observed_moments,model_moments))
assert eps_obs == QQ(1)/15 and delta_model == QQ(1)/30
assert all(abs(model_moments[j]-target_moments[j]) <= eps_obs+delta_model for j in range(2))

potential_by_type = {0:(QQ(0),QQ(1)/2), 1:(QQ(1)/2,QQ(1))}
def adaptive_e(i,x,history):
    if i == 0:
        return QQ(1)/3 if x == 0 else QQ(2)/3
    return QQ(1)/3 if x == 0 and history[-1] == 0 else QQ(2)/3

n = 2
target_ate = QQ(1)/2
expected_estimate = QQ(0)
mass = QQ(0)
for types in product((0,1), repeat=n):
    type_mass = QQ(1)/2**n
    for assignments in product((0,1), repeat=n):
        probability, history, scores = type_mass, (), []
        for i,(x,a) in enumerate(zip(types,assignments)):
            p = adaptive_e(i,x,history)
            probability *= p if a else 1-p
            y0,y1 = potential_by_type[x]
            scores.append(ht_score(p,y0,y1,a))
            history += (a,)
        expected_estimate += probability * sum(scores,QQ(0))/n
        mass += probability
assert mass == 1 and expected_estimate == target_ate
print("[PASS] SageMath bounded moments, calibrated misspecification, and adaptive superpopulation ATE")
# Heterogeneous-effect counterexample to the former direct-range argument.
# X is fresh IID Bernoulli(1/2); the propensity depends on observed X.
eta = QQ(1)/4
c_eta = 1/(eta*(1-eta))
heterogeneous_potential = {0:(QQ(0),QQ(1)), 1:(QQ(1),QQ(0))}
heterogeneous_propensity = {0:QQ(1)/4, 1:QQ(3)/4}
score_support = set()
expected_score = QQ(0)
for x in (0,1):
    y0,y1 = heterogeneous_potential[x]
    p = heterogeneous_propensity[x]
    for a in (0,1):
        probability = QQ(1)/2 * (p if a else 1-p)
        score = ht_score(p,y0,y1,a)
        score_support.add(score)
        expected_score += probability*score
assert score_support == {QQ(-4),QQ(0),QQ(4)}
assert max(score_support)-min(score_support) == 8
assert c_eta == QQ(16)/3
assert max(score_support)-min(score_support) > c_eta
assert expected_score == 0
corrected_mgf_constant_squared = c_eta**2 + 4
assert corrected_mgf_constant_squared == QQ(292)/9
print("[PASS] SageMath heterogeneous-effect range counterexample and corrected mgf constant")

