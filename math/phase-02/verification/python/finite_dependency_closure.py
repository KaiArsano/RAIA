#!/usr/bin/env python3
"""Finite exact checks for the Phase 02 registered dependency closure.

This is a synthetic graph-theoretic verification fixture, not an RAIA runtime
implementation or a real-world provenance capture tool.
"""

from __future__ import annotations

from dataclasses import dataclass
from itertools import combinations
from typing import FrozenSet, Iterable, Iterator, Sequence


@dataclass(frozen=True)
class Hyperedge:
    """A finite set of input artifacts jointly associated with one output."""

    inputs: FrozenSet[str]
    output: str

    def __post_init__(self) -> None:
        if not self.inputs:
            raise ValueError("A derivation hyperedge must have at least one input.")
        if not self.output:
            raise ValueError("An output artifact identifier must be non-empty.")


def affected_closure(
    sources: Iterable[str], edges: Sequence[Hyperedge]
) -> FrozenSet[str]:
    """Least forward-closed set under the conservative OR propagation rule.

    An output is added when at least one declared input is already in the
    inspection set. An output is added for examination, not automatically
    deleted.
    """
    closure = set(sources)
    if any(not source for source in closure):
        raise ValueError("Source artifact identifiers must be non-empty.")

    while True:
        additions = {
            edge.output
            for edge in edges
            if edge.inputs.intersection(closure)
        }
        updated = closure | additions
        if updated == closure:
            return frozenset(closure)
        closure = updated


def is_forward_closed(candidate: set[str], edges: Sequence[Hyperedge]) -> bool:
    """Whether every edge with an input in candidate has its output in candidate."""
    return all(
        edge.output in candidate
        for edge in edges
        if edge.inputs.intersection(candidate)
    )


def powerset(items: Sequence[str]) -> Iterator[set[str]]:
    """Enumerate subsets of the small test universe."""
    for size in range(len(items) + 1):
        for choice in combinations(items, size):
            yield set(choice)


def verify() -> None:
    # e1 and e2 form a dependency chain from source b.
    # e4 is multi-input: only d is affected, but h must still be examined.
    # e5 closes a cycle. The fixed-point algorithm must still terminate.
    edges = (
        Hyperedge(frozenset({"a", "b"}), "c"),
        Hyperedge(frozenset({"c"}), "d"),
        Hyperedge(frozenset({"e", "f"}), "g"),
        Hyperedge(frozenset({"d", "g"}), "h"),
        Hyperedge(frozenset({"h"}), "a"),
    )
    sources = frozenset({"b"})
    expected = frozenset({"a", "b", "c", "d", "h"})

    closure = affected_closure(sources, edges)
    assert closure == expected, (closure, expected)

    # The other branch is not reachable from b.
    assert "g" not in closure
    # The multi-input edge is triggered by one affected input: d.
    assert "h" in closure and "g" not in closure

    # Idempotence: closing an already closed set changes nothing.
    assert affected_closure(closure, edges) == closure

    # Monotonicity for this finite test: F subset F' implies Cl(F) subset Cl(F').
    larger_sources = frozenset({"b", "e"})
    larger_closure = affected_closure(larger_sources, edges)
    assert closure <= larger_closure

    # Minimality: enumerate every forward-closed superset of F and verify
    # that the computed closure is contained in each one.
    universe = sorted(
        set(sources)
        | {edge.output for edge in edges}
        | set().union(*(set(edge.inputs) for edge in edges))
    )
    closed_supersets = [
        subset
        for subset in powerset(universe)
        if sources <= subset and is_forward_closed(subset, edges)
    ]
    assert closed_supersets, "The universe itself must be forward closed."
    assert all(closure <= candidate for candidate in closed_supersets)

    print("Phase 02 finite dependency-closure checks: PASS")
    print(f"source set: {sorted(sources)}")
    print(f"closure: {sorted(closure)}")
    print(f"closed supersets checked: {len(closed_supersets)}")


if __name__ == "__main__":
    verify()
