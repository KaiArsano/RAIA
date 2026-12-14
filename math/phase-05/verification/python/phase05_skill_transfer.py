#!/usr/bin/env python3
"""Exact-rational finite checks for RAIA Phase 05.

These checks exercise finite fixtures and the stated arithmetic constants;
they are not substitutes for the general mathematical proofs.
"""

from fractions import Fraction as Q
from itertools import product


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


# Advanced finite checks: per-decision IS and primitive-to-option coupling.
def check_per_decision_importance_sampling_identity() -> None:
    behavior = (Q(1, 3), Q(1, 2))
    target = (Q(2, 3), Q(1, 4))
    gamma = Q(1, 2)
    weighted_expectation = Q(0)
    mass = Q(0)
    for actions in product((0, 1), repeat=2):
        probability = Q(1)
        prefix_weight = Q(1)
        score = Q(0)
        for t, action in enumerate(actions):
            b = behavior[t]
            pi = target[t]
            probability *= b if action else (1 - b)
            prefix_weight *= (pi / b) if action else ((1 - pi) / (1 - b))
            score += gamma**t * prefix_weight * Q(action)
        weighted_expectation += probability * score
        mass += probability
    target_return = target[0] + gamma * target[1]
    assert mass == 1
    assert weighted_expectation == target_return == Q(19, 24)
    print("[PASS] exact per-decision importance sampling reproduces the target-policy return")


def check_primitive_to_option_coupling_fixture() -> None:
    eps_p, eps_r, reward_bound = Q(1, 10), Q(1, 20), Q(1)
    duration, gamma = 2, Q(1, 2)

    # Task M remains at state 0. Task N moves to state 1 with probability
    # eps_p at each step, regardless of current state. The shared option
    # terminates deterministically after exactly two primitive transitions.
    m_terminal = {0: Q(1), 1: Q(0)}
    n_terminal = {0: (1 - eps_p)**duration,
                   1: 1 - (1 - eps_p)**duration}
    tv = sum(abs(m_terminal[s] - n_terminal[s]) for s in (0, 1)) / 2
    option_kernel_bound = min(Q(1), duration * eps_p)
    assert tv == Q(19, 100)
    assert tv <= option_kernel_bound == Q(1, 5)

    # Constant expected rewards differ by eps_r at each step. The actual
    # within-option discounted reward gap is the finite geometric sum.
    actual_reward_gap = eps_r * sum((gamma**u for u in range(duration)), Q(0))
    reward_gap_bound = sum(
        (
            gamma**u * (eps_r + reward_bound * min(Q(1), u * eps_p))
            for u in range(duration)
        ),
        Q(0),
    )
    assert actual_reward_gap == Q(3, 40)
    assert actual_reward_gap <= reward_gap_bound == Q(1, 8)

    semi_gap_bound = (
        reward_gap_bound / (1 - gamma)
        + gamma * reward_bound * option_kernel_bound / (1 - gamma)**2
    )
    actual_value_gap = actual_reward_gap / (1 - gamma**duration)
    assert actual_value_gap == Q(1, 10)
    assert actual_value_gap <= semi_gap_bound == Q(13, 20)
    print("[PASS] bounded-duration primitive coupling, reward accumulation, and semi-MDP transfer radius")


check_per_decision_importance_sampling_identity()
check_primitive_to_option_coupling_fixture()


# Doubly robust OPE, clipping-bias, and effective-sample-size fixtures.
def check_doubly_robust_ope_both_nuisance_branches() -> None:
    behavior_true = (Q(1, 3), Q(1, 2))
    behavior_fitted_wrong = (Q(1, 2), Q(1, 2))
    target = (Q(2, 3), Q(1, 4))
    gamma = Q(1, 2)
    rewards = ((Q(0), Q(1)), (Q(0), Q(1)))

    # Branch A: correct behavior propensities, deliberately zero Q/V model.
    # The DR score reduces to per-decision importance sampling.
    expected_dr = Q(0)
    mass = Q(0)
    for actions in product((0, 1), repeat=2):
        probability, prefix_weight, score = Q(1), Q(1), Q(0)
        for t, action in enumerate(actions):
            b, pi = behavior_true[t], target[t]
            probability *= b if action else 1 - b
            prefix_weight *= (pi / b) if action else (1 - pi) / (1 - b)
            score += gamma**t * prefix_weight * rewards[t][action]
        expected_dr += probability * score
        mass += probability
    target_return = target[0] + gamma * target[1]
    assert mass == 1
    assert expected_dr == target_return == Q(19, 24)

    # Branch B: incorrect propensity model, but the target Bellman Q/V model
    # is exact. The residual is zero on every history/action, so the score is
    # the exact initial target value regardless of fitted propensities.
    v1 = target[1]  # target expected final-step reward
    q0 = (Q(0) + gamma * v1, Q(1) + gamma * v1)
    v0 = target[0] + gamma * v1
    dr_scores = []
    for actions in product((0, 1), repeat=2):
        score = v0
        prefix_weight = Q(1)
        for t, action in enumerate(actions):
            b = behavior_fitted_wrong[t]
            pi = target[t]
            prefix_weight *= (pi / b) if action else (1 - pi) / (1 - b)
            if t == 0:
                residual = rewards[t][action] + gamma * v1 - q0[action]
            else:
                q1 = rewards[t][action]
                residual = rewards[t][action] - q1
            score += gamma**t * prefix_weight * residual
        dr_scores.append(score)
    assert all(value == target_return for value in dr_scores)
    print("[PASS] DR estimator is unbiased under correct behaviour weights or correct target Bellman values")


def check_importance_weight_clipping_bias_and_ess() -> None:
    # One-step example: behaviour selects the target action with probability
    # 1/3, target policy always selects it, and its reward is one.
    behavior_probability = Q(1, 3)
    importance_weight = Q(3)
    cap = Q(1)
    target_value = Q(1)
    clipped_expectation = behavior_probability * min(importance_weight, cap)
    clipping_bias = target_value - clipped_expectation
    tail_bound = behavior_probability * max(Q(0), importance_weight - cap)
    assert clipped_expectation == Q(1, 3)
    assert clipping_bias == tail_bound == Q(2, 3)

    weights = (Q(1), Q(3), Q(0), Q(2))
    ess = sum(weights, Q(0))**2 / sum((w*w for w in weights), Q(0))
    assert ess == Q(18, 7)
    assert Q(1) <= ess <= len(weights)
    print("[PASS] clipping introduces exactly the accounted tail bias; ESS diagnostic is within [1,n]")


check_doubly_robust_ope_both_nuisance_branches()
check_importance_weight_clipping_bias_and_ess()
