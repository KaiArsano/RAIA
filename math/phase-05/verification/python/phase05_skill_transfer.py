#!/usr/bin/env python3
"""Exact-rational finite checks for RAIA Phase 05.

These checks exercise finite fixtures and the stated arithmetic constants;
they are not substitutes for the general mathematical proofs.
"""

from fractions import Fraction as Q


def simulation_radius(gamma: Q, reward_error: Q, transition_tv: Q, reward_bound: Q) -> Q:
    assert Q(0) <= gamma < Q(1)
    assert reward_error >= 0 and transition_tv >= 0 and reward_bound >= 0
    return reward_error / (1 - gamma) + gamma * reward_bound * transition_tv / (1 - gamma) ** 2


def transfer_interval(estimate: Q, evaluation_error: Q, shift_radius: Q) -> tuple[Q, Q]:
    assert evaluation_error >= 0 and shift_radius >= 0
    return estimate - evaluation_error - 2 * shift_radius, estimate + evaluation_error + 2 * shift_radius


def check_simulation_radius() -> None:
    gamma = Q(1, 2)
    er = Q(1, 100)
    ep = Q(1, 200)
    radius = simulation_radius(gamma, er, ep, Q(1))
    assert radius == Q(3, 100)
    print("[PASS] exact discounted simulation radius is 3/100")


def check_transfer_decisions() -> None:
    lower, upper = transfer_interval(Q(3, 4), Q(1, 20), Q(3, 100))
    assert (lower, upper) == (Q(16, 25), Q(43, 50))
    assert lower > 0

    neg_lower, neg_upper = transfer_interval(Q(-1, 2), Q(1, 20), Q(3, 100))
    assert neg_upper == Q(-39, 100) and neg_upper < 0

    abstain_lower, abstain_upper = transfer_interval(Q(1, 20), Q(1, 10), Q(3, 100))
    assert abstain_lower < 0 < abstain_upper
    print("[PASS] positive, negative, and abstention decisions use the full uncertainty interval")


def check_advantage_shift() -> None:
    source_skill = Q(4, 5)
    source_baseline = Q(1, 5)
    target_skill = source_skill - Q(3, 100)
    target_baseline = source_baseline + Q(3, 100)
    assert abs((target_skill - target_baseline) - (source_skill - source_baseline)) <= Q(6, 100)
    print("[PASS] two policy-value shifts produce the 2δ advantage bound")


def check_conflicting_evidence() -> None:
    left = (Q(1, 5), Q(2, 5))
    right = (Q(3, 5), Q(4, 5))
    assert left[1] < right[0]
    assert max(left[0], right[0]) > min(left[1], right[1])
    overlap_a = (Q(1, 5), Q(3, 5))
    overlap_b = (Q(2, 5), Q(4, 5))
    assert max(overlap_a[0], overlap_b[0]) <= min(overlap_a[1], overlap_b[1])
    print("[PASS] disjoint intervals conflict; overlap alone is not treated as validation")


def main() -> None:
    check_simulation_radius()
    check_transfer_decisions()
    check_advantage_shift()
    check_conflicting_evidence()
    print("Phase 05 exact-rational checks passed.")


if __name__ == "__main__":
    main()


# Extended finite checks: trajectory importance weighting and semi-MDP arithmetic.
def check_trajectory_importance_sampling_identity() -> None:
    behavior, target, reward = Q(1, 3), Q(1), Q(3, 4)
    weighted_mean = behavior * (target / behavior) * reward
    assert weighted_mean == reward and target / behavior == 3
    print("[PASS] exact one-step trajectory importance-sampling identity")


def check_semi_mdp_bound_and_conflict_rule() -> None:
    gamma, reward_error, kernel_tv, reward_bound = Q(1, 2), Q(1, 100), Q(1, 200), Q(1)
    radius = reward_error / (1 - gamma) + reward_bound * kernel_tv / (1 - gamma) ** 2
    assert radius == Q(1, 25)
    left, right = (Q(1, 10), Q(2, 5)), (Q(1, 2), Q(4, 5))
    assert left[1] < right[0]
    a, b = (Q(1, 10), Q(3, 5)), (Q(2, 5), Q(4, 5))
    assert (max(a[0], b[0]), min(a[1], b[1])) == (Q(2, 5), Q(3, 5))
    assert Q(1, 100) + Q(2, 100) <= Q(3, 100)
    print("[PASS] semi-MDP simulation radius, conflict detection, and joint error budget")


check_trajectory_importance_sampling_identity()
check_semi_mdp_bound_and_conflict_rule()
