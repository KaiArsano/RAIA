"""Exact finite checks for RAIA Phase 03.

Checks finite predictive signatures, quotient minimality, provenance sidecars,
a reward-only counterexample, and the TV expectation bound using Fraction only.
This is a mathematical fixture, not a RAIA implementation or benchmark.
"""
from __future__ import annotations

from fractions import Fraction as Q
from itertools import combinations, product


HISTORIES = {
    "h0": {"qA": (Q(1, 2), Q(1, 2)), "qB": (Q(1), Q(0))},
    "h1": {"qA": (Q(1, 2), Q(1, 2)), "qB": (Q(1), Q(0))},
    "h2": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h3": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h4": {"qA": (Q(0), Q(1)), "qB": (Q(1, 2), Q(1, 2))},
    "h5": {"qA": (Q(0), Q(1)), "qB": (Q(1, 2), Q(1, 2))},
}
LINEAGE = {
    "h0": frozenset({"src-a", "src-b"}),
    "h1": frozenset({"src-a", "src-b"}),
    "h2": frozenset({"src-c"}),
    "h3": frozenset({"src-c", "src-d"}),
    "h4": frozenset({"src-e"}),
    "h5": frozenset({"src-e"}),
}


def signature(history: str) -> tuple[tuple[Q, ...], ...]:
    return tuple(HISTORIES[history][q] for q in sorted(HISTORIES[history]))


def tv(p: tuple[Q, ...], q: tuple[Q, ...]) -> Q:
    """TV for finite distributions: one half of the L1 distance."""
    assert len(p) == len(q)
    assert sum(p) == sum(q) == 1
    return sum(abs(x - y) for x, y in zip(p, q)) / 2


def expectation(p: tuple[Q, ...], utility: tuple[Q, ...]) -> Q:
    assert len(p) == len(utility)
    return sum(x * u for x, u in zip(p, utility))


def compositions(total: int, n: int):
    if n == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in compositions(total - first, n - 1):
            yield (first,) + rest


def verify_tv_bound_exhaustively() -> int:
    checked = 0
    distributions = [
        tuple(Q(x, 4) for x in xs) for xs in compositions(4, 3)
    ]
    utilities = list(product((Q(0), Q(1, 2), Q(1)), repeat=3))
    for p, q in combinations(distributions, 2):
        distance = tv(p, q)
        for utility in utilities:
            gap = abs(expectation(p, utility) - expectation(q, utility))
            assert gap <= distance, (p, q, utility, gap, distance)
            checked += 1

    p = (Q(1, 2), Q(1, 3), Q(1, 6))
    q = (Q(1, 6), Q(1, 3), Q(1, 2))
    utility = (Q(-2), Q(1), Q(4))
    gap = abs(expectation(p, utility) - expectation(q, utility))
    assert gap <= (Q(4) - Q(-2)) * tv(p, q)
    return checked + 1


def verify() -> None:
    histories = tuple(HISTORIES)
    signatures = {h: signature(h) for h in histories}
    classes: dict[tuple, set[str]] = {}
    for history, sig in signatures.items():
        classes.setdefault(sig, set()).add(history)

    for h, other in product(histories, repeat=2):
        equivalent = signatures[h] == signatures[other]
        assert equivalent == (signature(h) == signature(other))
        if not equivalent:
            assert signatures[h] != signatures[other]

    assert len(classes) == 3
    assert sorted(len(group) for group in classes.values()) == [2, 2, 2]

    carried = {h: (signatures[h], LINEAGE[h]) for h in histories}
    for h, other in product(histories, repeat=2):
        if carried[h] == carried[other]:
            assert signatures[h] == signatures[other]
            assert LINEAGE[h] == LINEAGE[other]

    # Equal immediate expected reward does not preserve future outcome laws.
    immediate_reward = {"left": Q(0), "right": Q(0)}
    future_law = {
        "left": (Q(1), Q(0)),
        "right": (Q(0), Q(1)),
    }
    assert immediate_reward["left"] == immediate_reward["right"]
    assert future_law["left"] != future_law["right"]

    checked = verify_tv_bound_exhaustively()
    print("Phase 03 Python exact finite checks: PASS")
    print(f"histories: {len(histories)}")
    print(f"predictive quotient classes: {len(classes)}")
    print(f"predictive compression ratio: {Q(len(classes), len(histories))}")
    print(f"TV/utility inequalities checked: {checked}")
    print("quotient, sidecar, reward-only counterexample: PASS")


if __name__ == "__main__":
    verify()
