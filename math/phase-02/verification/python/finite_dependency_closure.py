#!/usr/bin/env python3
"""Independent finite checks for Phase 02 registered dependency closure.

This is a synthetic graph-theoretic verification fixture, not an RAIA runtime
implementation or a real-world provenance capture tool.
"""

from __future__ import annotations

from dataclasses import dataclass
from itertools import combinations
from typing import FrozenSet, Iterable, Iterator, Sequence


@dataclass(frozen=True)
class Hyperedge:
    """A finite, nonempty set of input artifacts jointly derives one output."""

    inputs: FrozenSet[str]
    output: str

    def __post_init__(self) -> None:
        # A derivation has at least one used/influencing input. Exogenous
        # generations with no input are represented as source artifacts.
        if not self.inputs:
            raise ValueError("A derivation hyperedge must have at least one input.")
        if not self.output or any(not item for item in self.inputs):
            raise ValueError("Artifact identifiers must be non-empty.")


def affected_closure(
    sources: Iterable[str], edges: Sequence[Hyperedge]
) -> FrozenSet[str]:
    """Least forward-closed set under conservative OR propagation."""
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


def affected_closure_with_rounds(
    sources: Iterable[str], edges: Sequence[Hyperedge]
) -> tuple[FrozenSet[str], int]:
    """Return the closure and number of strict fixed-point iterations."""
    closure = set(sources)
    rounds = 0
    while True:
        additions = {
            edge.output
            for edge in edges
            if edge.inputs.intersection(closure)
        }
        updated = closure | additions
        if updated == closure:
            return frozenset(closure), rounds
        closure = updated
        rounds += 1


def is_forward_closed(candidate: set[str], edges: Sequence[Hyperedge]) -> bool:
    """Every edge with an input in candidate has its output in candidate."""
    return all(
        edge.output in candidate
        for edge in edges
        if edge.inputs.intersection(candidate)
    )


def powerset(items: Sequence[str]) -> Iterator[set[str]]:
    for size in range(len(items) + 1):
        for choice in combinations(items, size):
            yield set(choice)


def dependency_pairs(edges: Sequence[Hyperedge]) -> set[tuple[str, str]]:
    """Project each hyperedge to its conservative input-to-output pairs."""
    return {
        (source, edge.output)
        for edge in edges
        for source in edge.inputs
    }


def closure_from_pairs(
    sources: Iterable[str], pairs: set[tuple[str, str]]
) -> FrozenSet[str]:
    """Second, relation-based worklist implementation for cross-checking."""
    result = set(sources)
    frontier = list(sources)
    adjacency: dict[str, set[str]] = {}
    for source, target in pairs:
        adjacency.setdefault(source, set()).add(target)

    while frontier:
        source = frontier.pop()
        for target in adjacency.get(source, set()):
            if target not in result:
                result.add(target)
                frontier.append(target)
    return frozenset(result)


def verify() -> None:
    edges = (
        Hyperedge(frozenset({"a", "b"}), "c"),
        Hyperedge(frozenset({"c"}), "d"),
        Hyperedge(frozenset({"e", "f"}), "g"),
        Hyperedge(frozenset({"d", "g"}), "h"),
        Hyperedge(frozenset({"h"}), "a"),
    )
    universe = tuple("abcdefgh")
    all_subsets = list(powerset(universe))

    # Empty input sets are excluded from derivation hyperedges by definition.
    try:
        Hyperedge(frozenset(), "source")
    except ValueError:
        pass
    else:
        raise AssertionError("An empty-input derivation hyperedge was accepted.")

    # Test every possible source set over this finite eight-artifact universe.
    closures: dict[frozenset[str], FrozenSet[str]] = {}
    max_rounds = 0
    for seed in all_subsets:
        source_set = frozenset(seed)
        closure, rounds = affected_closure_with_rounds(source_set, edges)
        closures[source_set] = closure
        max_rounds = max(max_rounds, rounds)

        assert source_set <= closure
        assert is_forward_closed(set(closure), edges)
        assert affected_closure(closure, edges) == closure
        # At most one new artifact can be charged to each strict round.
        assert rounds <= len(universe) - len(source_set)

        # Independent worklist algorithm must compute exactly the same set.
        assert closure_from_pairs(source_set, dependency_pairs(edges)) == closure

        # Minimality: closure is contained in every closed superset of sources.
        for candidate in all_subsets:
            if source_set <= candidate and is_forward_closed(candidate, edges):
                assert closure <= candidate

    # Exhaustively check monotonicity for every nested pair of source sets.
    for smaller in all_subsets:
        small_closure = closures[frozenset(smaller)]
        for larger in all_subsets:
            if smaller <= larger:
                assert small_closure <= closures[frozenset(larger)]

    # A two-input derivation uses OR inspection semantics: one affected input
    # is sufficient to include the output, while the other branch stays out.
    assert closures[frozenset({"b"})] == frozenset({"a", "b", "c", "d", "h"})
    assert "g" not in closures[frozenset({"b"})]

    # Demonstrate what missing coverage means: an actual b -> z dependency
    # omitted from the registry produces an under-approximation.
    actual_pairs = dependency_pairs(edges) | {("b", "z")}
    registered_pairs = dependency_pairs(edges)
    registered = closure_from_pairs({"b"}, registered_pairs)
    actual = closure_from_pairs({"b"}, actual_pairs)
    assert registered < actual and "z" not in registered and "z" in actual

    # Demonstrate what an unsound extra edge means: a spurious b -> z edge
    # makes the registered closure an over-approximation.
    unsound_pairs = registered_pairs | {("b", "z")}
    true_without_spurious = closure_from_pairs({"b"}, registered_pairs)
    unsound_registered = closure_from_pairs({"b"}, unsound_pairs)
    assert "z" in unsound_registered and "z" not in true_without_spurious

    print("Phase 02 exhaustive finite dependency-closure checks: PASS")
    print(f"source subsets checked: {len(all_subsets)}")
    print(f"monotonicity pairs checked: {sum(1 for a in all_subsets for b in all_subsets if a <= b)}")
    print(f"maximum strict closure rounds: {max_rounds}")
    print(f"maximum allowed rounds: {len(universe)}")
    print("minimality, idempotence, forward-closure, missing-edge, and extra-edge checks: PASS")


if __name__ == "__main__":
    verify()
