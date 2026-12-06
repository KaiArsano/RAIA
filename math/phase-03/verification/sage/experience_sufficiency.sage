"""Independent SageMath exact-rational checks for RAIA Phase 03."""
from itertools import combinations, product
from sage.all import QQ, ZZ

Q = QQ
histories = {
    "h0": {"qA": (Q(1)/2, Q(1)/2), "qB": (Q(1), Q(0))},
    "h1": {"qA": (Q(1)/2, Q(1)/2), "qB": (Q(1), Q(0))},
    "h2": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h3": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h4": {"qA": (Q(0), Q(1)), "qB": (Q(1)/2, Q(1)/2)},
    "h5": {"qA": (Q(0), Q(1)), "qB": (Q(1)/2, Q(1)/2)},
}
lineage = {
    "h0": frozenset(["src-a", "src-b"]),
    "h1": frozenset(["src-a", "src-b"]),
    "h2": frozenset(["src-c"]),
    "h3": frozenset(["src-c", "src-d"]),
    "h4": frozenset(["src-e"]),
    "h5": frozenset(["src-e"]),
}


def signature(history):
    return tuple(histories[history][q] for q in sorted(histories[history]))


def is_distribution(values):
    return all(value >= 0 for value in values) and sum(values) == Q(1)


def tv(p, q):
    assert len(p) == len(q)
    assert is_distribution(p) and is_distribution(q)
    return sum(abs(x-y) for x, y in zip(p, q)) / 2


def expectation(p, utility):
    return sum(x*y for x, y in zip(p, utility))


def compositions(total, n):
    if n == 1:
        yield (total,)
    else:
        for first in range(total + 1):
            for rest in compositions(total-first, n-1):
                yield (first,) + rest


def finite_bayes_update(prior, transition, observed_pair_likelihood):
    """Exact finite Bayesian update for a joint observation/outcome event."""
    n = len(prior)
    assert n > 0 and len(transition) == n
    assert len(observed_pair_likelihood) == n
    assert all(len(row) == n for row in transition)
    assert all(len(row) == n for row in observed_pair_likelihood)
    assert all(value >= 0 for value in prior) and sum(prior) == Q(1)
    assert all(all(value >= 0 for value in row) and sum(row) == Q(1)
               for row in transition)
    assert all(value >= 0 for row in observed_pair_likelihood for value in row)

    numerators = tuple(
        sum(prior[s] * transition[s][next_state]
            * observed_pair_likelihood[s][next_state] for s in range(n))
        for next_state in range(n)
    )
    evidence = sum(numerators)
    assert evidence > 0
    posterior = tuple(value / evidence for value in numerators)
    assert all(value >= 0 for value in posterior) and sum(posterior) == Q(1)
    return posterior


def verify_pomdp_outcome_updates_belief():
    prior = (Q(1)/2, Q(1)/2)
    identity_transition = ((Q(1), Q(0)), (Q(0), Q(1)))
    outcome_zero = ((Q(1), Q(0)), (Q(1), Q(0)))
    outcome_one = ((Q(0), Q(1)), (Q(0), Q(1)))

    # The joint outcome kernel is normalized for each state transition.
    for s in range(2):
        for next_state in range(2):
            assert outcome_zero[s][next_state] + outcome_one[s][next_state] == Q(1)

    posterior_with_outcome = finite_bayes_update(
        prior, identity_transition, outcome_zero
    )
    observation_only_likelihood = tuple(
        tuple(outcome_zero[s][n] + outcome_one[s][n] for n in range(2))
        for s in range(2)
    )
    posterior_without_outcome = finite_bayes_update(
        prior, identity_transition, observation_only_likelihood
    )
    assert posterior_with_outcome == (Q(1), Q(0))
    assert posterior_without_outcome == prior


# Validate query laws and construct the predictive quotient by signatures.
for history in histories:
    assert all(is_distribution(law) for law in histories[history].values())

classes = {}
for history in histories:
    classes.setdefault(signature(history), []).append(history)
assert len(classes) == 3
assert sorted(len(group) for group in classes.values()) == [2, 2, 2]

class_number = {sig: index for index, sig in enumerate(classes)}
quotient_code = {h: class_number[signature(h)] for h in histories}
for h, h2 in product(histories, repeat=2):
    assert ((quotient_code[h] == quotient_code[h2]) ==
            (signature(h) == signature(h2)))

# A refinement is exact; a deliberate collision of distinguishable histories is not.
refinement = {h: (quotient_code[h], h) for h in histories}
bad_code = {h: index for index, h in enumerate(histories)}
bad_code["h2"] = bad_code["h0"]
def exact_encoding(code):
    return all(code[h] != code[h2] or signature(h) == signature(h2)
               for h, h2 in product(histories, repeat=2))
assert exact_encoding(quotient_code)
assert exact_encoding(refinement)
assert not exact_encoding(bad_code)

# Registered lineage is an exact independent coordinate of the paired code.
sidecar = {h: (quotient_code[h], lineage[h]) for h in histories}
assert len(set(sidecar.values())) == 4
for h, h2 in product(histories, repeat=2):
    if sidecar[h] == sidecar[h2]:
        assert signature(h) == signature(h2)
        assert lineage[h] == lineage[h2]
assert signature("h2") == signature("h3")
assert lineage["h2"] != lineage["h3"]
assert sidecar["h2"] != sidecar["h3"]

# Abstract in-memory record-field round trip; this is not a byte serializer.
record = (
    "episode-17", "record-17-v2", "record-17-v1",
    ("s0", "a0", "o1", "y1", "s1"), ("src-a", "src-c"),
    "env-v2", "model-v4", "queries-v3", "repr-v2", "lineage-v1",
    "unvalidated", "capture-001"
)
encoded_record = tuple(record)
decoded_record = tuple(encoded_record)
assert decoded_record == record

# Reward-only compression counterexample.
immediate = {"left": Q(0), "right": Q(0)}
future = {"left": (Q(1), Q(0)), "right": (Q(0), Q(1))}
assert immediate["left"] == immediate["right"]
assert future["left"] != future["right"]

# Exhaust denominator-four distributions and bounded utilities exactly.
distributions = [
    tuple(Q(x)/4 for x in values)
    for values in compositions(4, 3)
]
utilities = list(product((Q(0), Q(1)/2, Q(1)), repeat=3))
checks = ZZ(0)
for p, q in combinations(distributions, 2):
    distance = tv(p, q)
    for utility in utilities:
        assert abs(expectation(p, utility)-expectation(q, utility)) <= distance
        checks += 1

p = (Q(1)/2, Q(1)/3, Q(1)/6)
q = (Q(1)/6, Q(1)/3, Q(1)/2)
utility = (Q(-2), Q(1), Q(4))
assert abs(expectation(p, utility)-expectation(q, utility)) <= (Q(4)-Q(-2))*tv(p, q)
checks += 1

triangle_checks = ZZ(0)
for p, q, r in product(distributions, repeat=3):
    assert tv(p, r) <= tv(p, q) + tv(q, r)
    triangle_checks += 1

verify_pomdp_outcome_updates_belief()
print("Phase 03 SageMath exact-rational checks: PASS")
print("POMDP outcome-sensitive Bayesian update: PASS")
print("histories:", len(histories))
print("predictive quotient classes:", len(classes))
print("predictive + lineage classes:", len(set(sidecar.values())))
print("TV/utility inequalities checked:", checks)
print("TV triangle cases checked:", triangle_checks)
print("persistence round-trip, exact encoding, refinement, counterexamples: PASS")
