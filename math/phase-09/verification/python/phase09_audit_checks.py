#!/usr/bin/env python3
"""Finite exact checks for the Phase 09 verifier and statistical audit model."""

from fractions import Fraction
from itertools import product


def probability(event: frozenset[int], weights: tuple[Fraction, ...]) -> Fraction:
    return sum((weights[i] for i in event), Fraction(0, 1))


def subsets(n: int) -> list[frozenset[int]]:
    return [
        frozenset(i for i in range(n) if mask & (1 << i))
        for mask in range(1 << n)
    ]


def check_five_obligation_acceptance() -> int:
    checked = 0
    for flags in product((False, True), repeat=5):
        accepted = all(flags)
        requirements = tuple(flags)
        assert accepted == all(requirements)
        checked += 1
    return checked


def check_statistical_error_inclusions() -> int:
    """Exhaustively verify FP/FN events imply at least one component error."""
    checked = 0
    for truth in product((False, True), repeat=5):
        for evidence in product((False, True), repeat=5):
            valid_system = all(truth)
            audit_accepts = all(evidence)
            # Positive decision means the audit accepts the system.
            false_positive = (not valid_system) and audit_accepts
            false_negative = valid_system and not audit_accepts
            component_error = any(
                evidence[i] != truth[i] for i in range(5)
            )
            assert not false_positive or component_error
            assert not false_negative or component_error
            checked += 1
    return checked


def check_exact_union_bound() -> int:
    weights = (Fraction(1, 6), Fraction(2, 6), Fraction(3, 6))
    assert sum(weights) == 1
    all_events = subsets(len(weights))
    checked = 0
    for left in all_events:
        for right in all_events:
            assert probability(left | right, weights) <= (
                probability(left, weights) + probability(right, weights)
            )
            checked += 1
    for left in all_events:
        for middle in all_events:
            for right in all_events:
                lhs = probability(left | middle | right, weights)
                rhs = (
                    probability(left, weights)
                    + probability(middle, weights)
                    + probability(right, weights)
                )
                assert lhs <= rhs
                checked += 1
    return checked


def check_observation_collision() -> int:
    states = ((0, True), (0, False), (1, True), (1, False))
    observations = sorted({visible for visible, _ in states})
    decision_maps = list(product((False, True), repeat=len(observations)))
    checked = 0
    for decision_map in decision_maps:
        decide = dict(zip(observations, decision_map))
        exact_on_all_states = all(
            decide[visible] == forgotten for visible, forgotten in states
        )
        assert not exact_on_all_states
        checked += 1
    return checked


def main() -> None:
    truth_rows = check_five_obligation_acceptance()
    classification_rows = check_statistical_error_inclusions()
    union_cases = check_exact_union_bound()
    observation_rules = check_observation_collision()
    print(
        "Phase 09 exact checks passed:",
        f"{truth_rows} five-obligation rows;",
        f"{classification_rows} FP/FN classifications;",
        f"{union_cases} exact-rational union cases;",
        f"{observation_rules} observation-only decision maps.",
    )


if __name__ == "__main__":
    main()
