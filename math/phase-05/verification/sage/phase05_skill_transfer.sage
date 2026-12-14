#!/usr/bin/env sage
"""SageMath exact-rational cross-checks for RAIA Phase 05."""

from sage.all import QQ
from itertools import product

Q = QQ

def simulation_radius(gamma, reward_error, transition_tv, reward_bound):
    assert Q(0) <= gamma < Q(1)
    assert min(reward_error, transition_tv, reward_bound) >= 0
    return reward_error / (1 - gamma) + gamma * reward_bound * transition_tv / (1 - gamma)**2

def transfer_interval(estimate, eval_error, shift):
    assert eval_error >= 0 and shift >= 0
    return (estimate - eval_error - 2 * shift, estimate + eval_error + 2 * shift)

gamma, er, ep, reward_bound = Q(1)/2, Q(1)/100, Q(1)/200, Q(1)
delta = simulation_radius(gamma, er, ep, reward_bound)
assert delta == Q(3)/100

positive = transfer_interval(Q(3)/4, Q(1)/20, delta)
negative = transfer_interval(-Q(1)/2, Q(1)/20, delta)
uncertain = transfer_interval(Q(1)/20, Q(1)/10, delta)
assert positive[0] == Q(16)/25 and positive[0] > 0
assert negative[1] == -Q(39)/100 and negative[1] < 0
assert uncertain[0] < 0 < uncertain[1]

for skill_value in (Q(0), Q(1)/5, Q(1)/2, Q(1)):
    for baseline_value in (Q(0), Q(1)/4, Q(3)/4, Q(1)):
        for skill_shift in (-delta, delta):
            for baseline_shift in (-delta, delta):
                source_gain = skill_value - baseline_value
                target_gain = (skill_value + skill_shift) - (baseline_value + baseline_shift)
                assert abs(target_gain - source_gain) <= 2 * delta

left = (Q(1)/5, Q(2)/5)
right = (Q(3)/5, Q(4)/5)
assert left[1] < right[0]
overlap_left = (Q(1)/5, Q(3)/5)
overlap_right = (Q(2)/5, Q(4)/5)
assert max(overlap_left[0], overlap_right[0]) <= min(overlap_left[1], overlap_right[1])
print("[PASS] SageMath exact Phase 05 simulation, transfer, and interval checks")


# Extended exact-rational checks: importance sampling and semi-MDP interval.
behavior, target, reward = Q(1)/3, Q(1), Q(3)/4
assert behavior * (target / behavior) * reward == reward
gamma, reward_error, kernel_tv, reward_bound = Q(1)/2, Q(1)/100, Q(1)/200, Q(1)
semi_radius = reward_error / (1 - gamma) + reward_bound * kernel_tv / (1 - gamma)**2
assert semi_radius == Q(1)/25
left, right = (Q(1)/10, Q(2)/5), (Q(1)/2, Q(4)/5)
assert left[1] < right[0]
a, b = (Q(1)/10, Q(3)/5), (Q(2)/5, Q(4)/5)
assert (max(a[0], b[0]), min(a[1], b[1])) == (Q(2)/5, Q(3)/5)
assert Q(1)/100 + Q(2)/100 <= Q(3)/100
print("[PASS] SageMath trajectory importance sampling, semi-MDP radius, and evidence conflict")


# Advanced exact SageMath checks: per-decision importance sampling and
# primitive-to-option coupling under a deterministic duration cap.
behavior = (QQ(1)/3, QQ(1)/2)
target = (QQ(2)/3, QQ(1)/4)
gamma = QQ(1)/2
weighted_expectation, mass = QQ(0), QQ(0)
for actions in product((0,1), repeat=2):
    probability, prefix_weight, score = QQ(1), QQ(1), QQ(0)
    for t,a in enumerate(actions):
        b,pi = behavior[t],target[t]
        probability *= b if a else 1-b
        prefix_weight *= (pi/b) if a else ((1-pi)/(1-b))
        score += gamma**t * prefix_weight * QQ(a)
    weighted_expectation += probability*score
    mass += probability
assert mass == 1 and weighted_expectation == QQ(19)/24

eps_p,eps_r,R,L = QQ(1)/10,QQ(1)/20,QQ(1),2
m_terminal = {0:QQ(1),1:QQ(0)}
n_terminal = {0:(1-eps_p)**L,1:1-(1-eps_p)**L}
tv = sum(abs(m_terminal[s]-n_terminal[s]) for s in (0,1))/2
q_bound = min(QQ(1),L*eps_p)
assert tv == QQ(19)/100 and tv <= q_bound == QQ(1)/5
reward_gap = eps_r*sum((gamma**u for u in range(L)),QQ(0))
reward_bound = sum((gamma**u*(eps_r+R*min(QQ(1),u*eps_p)) for u in range(L)),QQ(0))
assert reward_gap == QQ(3)/40 and reward_gap <= reward_bound == QQ(1)/8
semi_bound = reward_bound/(1-gamma)+gamma*R*q_bound/(1-gamma)**2
actual_gap = reward_gap/(1-gamma**L)
assert actual_gap == QQ(1)/10 and actual_gap <= semi_bound == QQ(13)/20
print("[PASS] SageMath per-decision OPE and bounded-duration option coupling")


# Doubly robust OPE, clipping-bias, and effective-sample-size fixtures.
behavior_true = (QQ(1)/3, QQ(1)/2)
behavior_wrong = (QQ(1)/2, QQ(1)/2)
target = (QQ(2)/3, QQ(1)/4)
gamma = QQ(1)/2
reward = ((QQ(0),QQ(1)),(QQ(0),QQ(1)))
dr_mean, mass = QQ(0), QQ(0)
for actions in product((0,1), repeat=2):
    probability, weight, score = QQ(1), QQ(1), QQ(0)
    for t,a in enumerate(actions):
        b,pi = behavior_true[t],target[t]
        probability *= b if a else 1-b
        weight *= (pi/b) if a else ((1-pi)/(1-b))
        score += gamma**t*weight*reward[t][a]
    dr_mean += probability*score
    mass += probability
target_return = target[0] + gamma*target[1]
assert mass == 1 and dr_mean == target_return == QQ(19)/24

v1 = target[1]
q0 = (gamma*v1, 1+gamma*v1)
v0 = target[0]+gamma*v1
for actions in product((0,1),repeat=2):
    score, weight = v0, QQ(1)
    for t,a in enumerate(actions):
        b,pi=behavior_wrong[t],target[t]
        weight *= (pi/b) if a else ((1-pi)/(1-b))
        residual = (reward[t][a] + gamma*v1 - q0[a]) if t==0 else (reward[t][a]-reward[t][a])
        score += gamma**t*weight*residual
    assert score == target_return

clip_expectation = QQ(1)/3*min(QQ(3),QQ(1))
clip_bias = QQ(1)-clip_expectation
tail = QQ(1)/3*max(QQ(0),QQ(3)-QQ(1))
assert clip_bias == tail == QQ(2)/3
weights=(QQ(1),QQ(3),QQ(0),QQ(2))
ess=sum(weights)**2/sum(w*w for w in weights)
assert ess == QQ(18)/7 and 1 <= ess <= len(weights)
print("[PASS] SageMath DR robustness branches, clipping bias, and ESS")
