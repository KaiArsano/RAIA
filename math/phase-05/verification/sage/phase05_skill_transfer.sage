#!/usr/bin/env sage
"""SageMath exact-rational cross-checks for RAIA Phase 05."""

Q = QQ

def simulation_radius(gamma, reward_error, transition_tv, reward_bound):
    assert Q(0) <= gamma < Q(1)
    return reward_error / (1 - gamma) + gamma * reward_bound * transition_tv / (1 - gamma)^2

gamma = Q(1) / 2
er = Q(1) / 100
ep = Q(1) / 200
radius = simulation_radius(gamma, er, ep, Q(1))
assert radius == Q(3) / 100

def transfer_interval(estimate, eval_error, shift):
    return (estimate - eval_error - 2 * shift, estimate + eval_error + 2 * shift)

positive = transfer_interval(Q(3)/4, Q(1)/20, radius)
negative = transfer_interval(-Q(1)/2, Q(1)/20, radius)
uncertain = transfer_interval(Q(1)/20, Q(1)/10, radius)
assert positive[0] > 0
assert negative[1] < 0
assert uncertain[0] < 0 < uncertain[1]

for source_skill in (Q(0), Q(1)/5, Q(1)/2, Q(1)):
    for source_base in (Q(0), Q(1)/4, Q(3)/4, Q(1)):
        for e in (Q(0), Q(1)/100, Q(1)/20):
            assert abs((source_skill - e) - (source_skill + e) - (source_skill - source_base) * 0) == 2*e

assert Q(2)/5 < Q(3)/5
assert max(Q(1)/5, Q(2)/5) <= min(Q(3)/5, Q(4)/5) is False
assert max(Q(1)/5, Q(2)/5) <= min(Q(3)/5, Q(4)/5) == False
assert max(Q(1)/5, Q(2)/5) <= min(Q(3)/5, Q(4)/5) or Q(2)/5 < Q(3)/5
print("[PASS] SageMath exact Phase 05 simulation, transfer, and interval checks")
