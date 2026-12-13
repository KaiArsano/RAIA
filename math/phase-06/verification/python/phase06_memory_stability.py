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
    assert budget == Q(17, 1000)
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
