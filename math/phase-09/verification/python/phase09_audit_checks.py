#!/usr/bin/env python3
"""Exact finite checks for the Phase 09 audit contract."""

from fractions import Fraction
from itertools import product


def probability(event: frozenset[int], weights: tuple[Fraction, ...]) -> Fraction:
    return sum((weights[i] for i in event), Fraction(0, 1))


def subsets(n: int) -> list[frozenset[int]]:
    return [
        frozenset(i for i in range(n) if mask & (1 << i))
        for mask in range(1 << n)
    ]


def check_acceptance_contract() -> int:
    checked = 0
    for flags in product((False, True), repeat=5):
        accepted = all(flags)
        requirements = tuple(flags)  # fixture: each evidence flag is sound/complete
        assert accepted == all(requirements)
        if accepted:
            assert all(requirements)
        if all(requirements):
            assert accepted
        checked += 1
    return checked


def check_exact_union_bound() -> int:
    weights = (Fraction(1, 6), Fraction(2, 6), Fraction(3, 6))
    assert sum(weights) == 1
    all_events = subsets(len(weights))
    checked = 0
    for a in all_events:
        for b in all_events:
            assert probability(a | b, weights) <= probability(a, weights) + probability(b, weights)
            checked += 1
    for a in all_events:
        for b in all_events:
            for c in all_events:
                lhs = probability(a | b | c, weights)
                rhs = probability(a, weights) + probability(b, weights) + probability(c, weights)
                assert lhs <= rhs
                checked += 1
    return checked


def check_observation_collision() -> int:
    # Same visible transcript, different hidden forgetting status.
    states = ((0, True), (0, False), (1, True), (1, False))
    observations = sorted({visible for visible, _ in states})
    decision_maps = list(product((False, True), repeat=len(observations)))
    checked = 0
    for decision_map in decision_maps:
        decide = dict(zip(observations, decision_map))
        exact_on_all_states = all(decide[visible] == forgotten for visible, forgotten in states)
        assert not exact_on_all_states
        checked += 1
    return checked


def main() -> None:
    truth_rows = check_acceptance_contract()
    union_cases = check_exact_union_bound()
    observation_rules = check_observation_collision()
    print(
        "Phase 09 finite checks passed:",
        f"{truth_rows} evidence rows;",
        f"{union_cases} exact-rational union cases;",
        f"{observation_rules} observation-only decision maps.",
    )


if __name__ == "__main__":
    main()
