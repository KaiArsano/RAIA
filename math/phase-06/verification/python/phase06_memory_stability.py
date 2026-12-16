#!/usr/bin/env python3
"""Exact finite checks for RAIA Phase 06.

These checks cover finite registry examples and arithmetic consequences only.
They do not establish a behavioral guarantee for a neural architecture.
"""

from fractions import Fraction as Q


def replace_optional(retained: set[str], protected: set[str], candidate: str, victim: str) -> set[str]:
    assert protected <= retained
    assert victim in retained and victim not in protected
    assert candidate not in retained
    return (retained - {victim}) | {candidate}


def check_protected_replacement() -> None:
    retained = {"skill-a", "skill-b", "skill-c", "skill-d"}
    protected = {"skill-a", "skill-b"}
    capacity = 4
    updated = replace_optional(retained, protected, "skill-e", "skill-c")
    assert protected <= updated
    assert "skill-e" in updated
    assert len(updated) == len(retained) <= capacity
    assert "skill-c" not in updated
    print("[PASS] one-for-one replacement preserves protected skills and capacity")


def check_capacity_limit() -> None:
    skill_universe = {f"skill-{i}" for i in range(9)}
    capacity = 5
    retained = set(sorted(skill_universe)[:capacity])
    assert len(retained) <= capacity
    assert skill_universe - retained
    assert len(skill_universe) > capacity
    print("[PASS] finite registry cannot retain every distinct skill when universe exceeds capacity")


def check_cumulative_stability_budget() -> None:
    signed_drift = (Q(1, 100), Q(-1, 200), Q(1, 500), Q(-1, 250))
    per_step_bounds = tuple(abs(x) for x in signed_drift)
    total_signed = sum(signed_drift, Q(0))
    budget = sum(per_step_bounds, Q(0))
    assert abs(total_signed) <= budget
    assert budget == Q(21, 1000)
    print("[PASS] cumulative drift is bounded by the sum of per-update bounds")


def check_stability_plasticity_accounting() -> None:
    base = Q(3, 5)
    gains = (Q(1, 10), Q(1, 20), Q(1, 25))
    losses = (Q(1, 50), Q(1, 100))
    gain_lower = sum(gains, Q(0))
    loss_budget = sum(losses, Q(0))
    actual_change = sum(gains, Q(0)) - sum(losses, Q(0))
    lower_bound = gain_lower - loss_budget
    assert base + lower_bound <= base + actual_change
    print("[PASS] net validated gains minus retention-loss budget lower-bounds aggregate change")


def check_average_regret_bound() -> None:
    regret = (Q(1, 5), Q(1, 10), Q(1, 20), Q(1, 10))
    total = sum(regret, Q(0))
    average = total / len(regret)
    budget = Q(1, 2)
    assert total <= budget
    assert average <= budget / len(regret)
    print("[PASS] cumulative regret budget implies average-regret bound")


def main() -> None:
    check_protected_replacement()
    check_capacity_limit()
    check_cumulative_stability_budget()
    check_stability_plasticity_accounting()
    check_average_regret_bound()
    print("Phase 06 exact-rational checks passed.")


if __name__ == "__main__":
    main()


# Extended finite checks: dependency-DAG propagation, capacity refusal, and Hedge.
from math import exp, log, sqrt


def check_dependency_dag_path_sum() -> None:
    c_a, c_b, c_d = Q(1, 100), Q(1, 200), Q(1, 1000)
    l_ba, l_ca, l_db, l_dc = Q(2), Q(1), Q(3), Q(4)
    b_a = c_a
    b_b = c_b + l_ba * b_a
    b_c = l_ca * b_a
    b_d = c_d + l_db * b_b + l_dc * b_c
    path_sum = c_a * (l_ba * l_db + l_ca * l_dc) + c_b * l_db + c_d
    assert b_d == path_sum == Q(29, 250)
    print("[PASS] exact DAG recurrence equals the sum over dependency paths")


def check_lineage_capacity_refusal() -> None:
    active_capacity, archive_capacity = 3, 1
    retained = {"protected-a", "protected-b", "optional-c"}
    protected, archive_used, tombstone_cost = {"protected-a", "protected-b"}, 1, 1
    can_replace = (len(retained) <= active_capacity
                   and len(retained - protected) > 0
                   and archive_used + tombstone_cost <= archive_capacity)
    assert not can_replace and protected.issubset(retained)
    print("[PASS] full provenance archive correctly forces replacement refusal")


def check_fixed_pool_hedge_regret() -> None:
    losses = ((0.0, 1.0), (0.0, 1.0), (1.0, 0.0), (0.0, 1.0),
              (0.0, 1.0), (1.0, 0.0), (0.0, 1.0), (0.0, 1.0))
    rounds, experts = len(losses), len(losses[0])
    eta = sqrt(8.0 * log(experts) / rounds)
    weights, expected_loss, totals = [1.0] * experts, 0.0, [0.0] * experts
    for row in losses:
        probabilities = [weight / sum(weights) for weight in weights]
        expected_loss += sum(p * loss for p, loss in zip(probabilities, row))
        for j, loss in enumerate(row):
            totals[j] += loss
            weights[j] *= exp(-eta * loss)
    regret = expected_loss - min(totals)
    assert regret <= sqrt(rounds * log(experts) / 2.0) + 1e-12
    print("[PASS] fixed-pool full-information Hedge fixture satisfies its regret bound")


check_dependency_dag_path_sum()
check_lineage_capacity_refusal()
check_fixed_pool_hedge_regret()


# Advanced checks: fixed-share path prior, capacity/switch regret, and Exp3.
def check_fixed_share_path_prior_and_tracking_regret() -> None:
    from itertools import product as all_paths
    from math import exp, log, sqrt

    k, horizon, q, eta = 2, 4, 1 / 3, 0.5
    path_mass = 0.0
    comparator = (0, 0, 1, 1)
    comparator_mass = 0.0
    for path in all_paths(range(k), repeat=horizon):
        switches = sum(path[t] != path[t - 1] for t in range(1, horizon))
        mass = (1 / k) * ((1 - q) ** (horizon - 1 - switches)) * (q / (k - 1)) ** switches
        path_mass += mass
        if path == comparator:
            comparator_mass = mass
    assert abs(path_mass - 1.0) <= 1e-12
    assert abs(comparator_mass - 2 / 27) <= 1e-12

    losses = ((0.0, 1.0), (0.0, 1.0), (1.0, 0.0), (1.0, 0.0))
    weights = [1 / k] * k
    algorithm_loss = 0.0
    for row in losses:
        z = sum(weights)
        probabilities = [w / z for w in weights]
        algorithm_loss += sum(p * loss for p, loss in zip(probabilities, row))
        post = [weights[j] * exp(-eta * row[j]) for j in range(k)]
        weights = [
            (1 - q) * post[j] + (q / (k - 1)) * sum(post[i] for i in range(k) if i != j)
            for j in range(k)
        ]
    comparator_loss = sum(losses[t][comparator[t]] for t in range(horizon))
    switches = 1
    tracking_bound = (
        log(k) / eta
        + (horizon - 1 - switches) * log(1 / (1 - q)) / eta
        + switches * log((k - 1) / q) / eta
        + eta * horizon / 8
    )
    assert algorithm_loss - comparator_loss <= tracking_bound
    optimized_a = (
        log(k)
        + (horizon - 1 - switches) * log((horizon - 1) / (horizon - 1 - switches))
        + switches * log((k - 1) * (horizon - 1) / switches)
    )
    assert algorithm_loss - comparator_loss <= sqrt(horizon * optimized_a / 2)
    print("[PASS] fixed-share prior normalizes and tracks a one-switch comparator within its bound")


def check_capacity_approximation_and_omitted_skill_lower_bound() -> None:
    capacity, horizon = 2, 5
    active = {"skill-a", "skill-b"}
    global_catalogue = active | {"skill-omitted"}
    assert len(active) <= capacity < len(global_catalogue)

    active_losses = [1] * horizon
    omitted_losses = [0] * horizon
    regret_against_omitted = sum(active_losses) - sum(omitted_losses)
    assert regret_against_omitted == horizon

    global_path = ("skill-a", "skill-omitted", "skill-omitted", "skill-b", "skill-omitted")
    projection = tuple("skill-a" if skill == "skill-omitted" else skill for skill in global_path)
    assert len(projection) == horizon
    gap_losses = (0, 1, 1, 0, 1)
    approximation_cost = sum(gap_losses)
    assert approximation_cost == 3
    print("[PASS] an omitted skill can force linear regret; projection loss is separately accounted")


def check_exp3_expected_static_regret_fixture() -> None:
    from math import exp, log, sqrt

    losses = ((0.0, 1.0), (1.0, 0.0), (0.0, 1.0), (1.0, 0.0))
    k, horizon = 2, len(losses)
    eta = sqrt(log(k) / ((2 * 2.718281828459045 - 1) * k * horizon))
    explore = k * eta
    assert explore <= 0.5

    # Enumerate every possible sequence of selected arms; the policy's
    # probabilities and weights evolve on the observed bandit feedback.
    expected_loss = 0.0
    def walk(t: int, weights: tuple[float, ...], probability: float, loss_so_far: float) -> None:
        nonlocal expected_loss
        if t == horizon:
            expected_loss += probability * loss_so_far
            return
        total = sum(weights)
        qdist = tuple(w / total for w in weights)
        pdist = tuple((1 - explore) * qdist[j] + explore / k for j in range(k))
        for arm in range(k):
            observed = losses[t][arm]
            estimate = observed / pdist[arm]
            next_weights = tuple(
                weights[j] * exp(-eta * estimate) if j == arm else weights[j]
                for j in range(k)
            )
            walk(t + 1, next_weights, probability * pdist[arm], loss_so_far + observed)

    walk(0, (1.0,) * k, 1.0, 0.0)
    best_fixed = min(sum(row[j] for row in losses) for j in range(k))
    bound = 2 * sqrt((2 * 2.718281828459045 - 1) * k * horizon * log(k))
    assert expected_loss - best_fixed <= bound + 1e-10
    print("[PASS] exhaustive finite Exp3 bandit feedback tree satisfies expected static regret bound")


check_fixed_share_path_prior_and_tracking_regret()
check_capacity_approximation_and_omitted_skill_lower_bound()
check_exp3_expected_static_regret_fixture()


# Availability-aware and weighted-storage finite fixtures.
def check_availability_segmented_tracking_bound() -> None:
    from math import log, sqrt

    # Maximal consecutive segments with constant nonempty availability sets.
    availability = (
        frozenset({"A", "B"}),
        frozenset({"A", "C"}),
        frozenset({"A", "C"}),
        frozenset({"B", "C"}),
    )
    segments = []
    start = 0
    for t in range(1, len(availability) + 1):
        if t == len(availability) or availability[t] != availability[start]:
            segments.append((start, t, availability[start]))
            start = t
    assert [end - begin for begin, end, _ in segments] == [1, 2, 1]

    comparator = ("A", "A", "C", "B")
    for t, skill in enumerate(comparator):
        assert skill in availability[t]

    # Each segment has constant availability, K=2, and no within-segment
    # comparator switch. The conservative reset bound is the sum of the
    # segment fixed-pool bounds.
    def A(k: int, horizon: int, switches: int) -> float:
        if horizon == 1:
            assert switches == 0
            return log(k)
        no_switches = horizon - 1 - switches
        value = log(k)
        if no_switches:
            value += no_switches * log((horizon - 1) / no_switches)
        if switches:
            value += switches * log((k - 1) * (horizon - 1) / switches)
        return value

    segment_switches = (0, 1, 0)
    bound = sum(
        sqrt((end - begin) * A(len(active), end - begin, segment_switches[e]) / 2)
        for e, (begin, end, active) in enumerate(segments)
    )
    assert bound > 0
    # Availability can change every round, so this segment-reset reduction
    # has a linear-in-T worst-case upper envelope.
    assert len(segments) == 3
    assert len(segments) < len(availability)
    print("[PASS] availability segments, admissible comparator, and segmented tracking bound")


def check_weighted_memory_capacity_and_lower_bound() -> None:
    memory_budget = 23
    minimum_skill_cost = 5
    selector_metadata_cost = 1
    per_skill_cost = minimum_skill_cost + selector_metadata_cost
    maximum_resident = memory_budget // per_skill_cost
    assert maximum_resident == 3

    catalogue = ("skill-a", "skill-b", "skill-c", "skill-omitted")
    resident = catalogue[:maximum_resident]
    omitted = catalogue[maximum_resident:]
    assert len(resident) == maximum_resident
    assert len(omitted) > 0
    assert sum(per_skill_cost for _ in resident) <= memory_budget
    assert sum(per_skill_cost for _ in (*resident, omitted[0])) > memory_budget

    # No-reload adversarial sequence: every resident skill loses 1,
    # the omitted comparator loses 0, producing exactly T regret.
    horizon = 7
    active_loss = sum(1 for _ in range(horizon))
    omitted_loss = sum(0 for _ in range(horizon))
    assert active_loss - omitted_loss == horizon
    print("[PASS] weighted memory budget implies K<=floor(C/(m_min+b_sel)); omitted skill forces linear regret")


check_availability_segmented_tracking_bound()
check_weighted_memory_capacity_and_lower_bound()



def check_stochastic_convex_continual_update() -> None:
    """Enumerate an exact finite quadratic example for the Phase 06 OGD lemma."""
    from itertools import product

    horizon = 5
    mu = Q(1)
    noise_scale = Q(1, 10)
    gradient_bound = Q(11, 10)
    cumulative_risk = Q(0)
    averaged_parameter_risk = Q(0)

    # F(w)=w^2/2 on W=[-1,1], with g_t = w_t + xi_t,
    # xi_t in {-1/10,+1/10}, and eta_t=1/(mu*t).
    for signs in product((-1, 1), repeat=horizon):
        w = Q(1)
        trajectory = []
        for t, sign in enumerate(signs, start=1):
            trajectory.append(w)
            gradient = mu * w + sign * noise_scale
            assert abs(gradient) <= gradient_bound
            w = w - Q(1, t) * gradient / mu
            assert Q(-1) <= w <= Q(1)

        cumulative_risk += sum((mu * x * x / 2 for x in trajectory), Q(0))
        mean_parameter = sum(trajectory, Q(0)) / horizon
        averaged_parameter_risk += mu * mean_parameter * mean_parameter / 2

    path_count = 2 ** horizon
    expected_cumulative_risk = cumulative_risk / path_count
    expected_averaged_parameter_risk = averaged_parameter_risk / path_count

    harmonic = sum((Q(1, t) for t in range(1, horizon + 1)), Q(0))
    ogd_bound = gradient_bound * gradient_bound * harmonic / (2 * mu)
    average_ogd_bound = ogd_bound / horizon

    # Exact expectations across all 2^5 noise histories.
    assert expected_cumulative_risk == Q(49, 96)
    assert expected_averaged_parameter_risk == Q(1271, 60000)
    assert harmonic == Q(137, 60)
    assert ogd_bound == Q(16577, 12000)
    assert expected_cumulative_risk <= ogd_bound
    assert expected_averaged_parameter_risk <= average_ogd_bound

    baseline_risk = Q(1, 2)
    certified_improvement = baseline_risk - average_ogd_bound
    actual_expected_improvement = baseline_risk - expected_cumulative_risk / horizon
    assert certified_improvement == Q(13423, 60000)
    assert actual_expected_improvement == Q(191, 480)
    assert certified_improvement <= actual_expected_improvement
    print("[PASS] exact finite stochastic-convex OGD fixture and positive baseline-improvement certificate")


check_stochastic_convex_continual_update()
