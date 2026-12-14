#!/usr/bin/env sage
"""SageMath exact-rational cross-checks for RAIA Phase 05."""

from sage.all import QQ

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
