"""Independent SageMath exhaustive check for Phase 02 closure semantics.

This is a finite mathematical test fixture, not provenance capture software.
"""

from itertools import combinations
from sage.all import Set, ZZ


edges = [
    (Set(["a", "b"]), "c"),
    (Set(["c"]), "d"),
    (Set(["e", "f"]), "g"),
    (Set(["d", "g"]), "h"),
    (Set(["h"]), "a"),
]
universe = tuple("abcdefgh")


def closure(seed, hyperedges):
    current = Set(seed)
    rounds = 0
    while True:
        additions = Set(
            output
            for inputs, output in hyperedges
            if len(inputs.intersection(current)) > 0
        )
        updated = current.union(additions)
        if updated == current:
            return current, ZZ(rounds)
        current = updated
        rounds += 1


def is_forward_closed(candidate, hyperedges):
    return all(
        output in candidate
        for inputs, output in hyperedges
        if len(inputs.intersection(candidate)) > 0
    )


def powerset(items):
    return [
        Set(choice)
        for size in range(len(items) + 1)
        for choice in combinations(items, size)
    ]


def pair_closure(seed, relation):
    """A worklist closure independent of the hyperedge fixed-point loop."""
    result = Set(seed)
    frontier = list(seed)
    adjacency = {}
    for source, target in relation:
        adjacency.setdefault(source, set()).add(target)
    while frontier:
        source = frontier.pop()
        for target in adjacency.get(source, set()):
            if target not in result:
                result = result.union(Set([target]))
                frontier.append(target)
    return result


all_subsets = powerset(universe)
registered_pairs = {
    (source, output)
    for inputs, output in edges
    for source in inputs
}

# Exhaustively check all 256 source sets.
closures = {}
max_rounds = ZZ(0)
for seed in all_subsets:
    result, rounds = closure(seed, edges)
    closures[tuple(sorted(seed))] = result
    max_rounds = max(max_rounds, rounds)

    assert seed.issubset(result)
    assert is_forward_closed(result, edges)
    repeated, repeated_rounds = closure(result, edges)
    assert repeated == result
    assert pair_closure(seed, registered_pairs) == result
    assert rounds <= ZZ(len(universe) - len(seed))

    # Least-closed-superset property by exhaustive candidate enumeration.
    for candidate in all_subsets:
        if seed.issubset(candidate) and is_forward_closed(candidate, edges):
            assert result.issubset(candidate)

# Exhaustive monotonicity over all nested pairs of source sets.
nested_pairs = ZZ(0)
for smaller in all_subsets:
    small_result = closures[tuple(sorted(smaller))]
    for larger in all_subsets:
        if smaller.issubset(larger):
            nested_pairs += 1
            assert small_result.issubset(closures[tuple(sorted(larger))])

# Known OR-propagation example and cycle.
assert closures[("b",)] == Set(["a", "b", "c", "d", "h"])
assert "g" not in closures[("b",)]

# Incomplete registry under-approximates actual dependency closure.
actual_pairs = registered_pairs | {("b", "z")}
registered = pair_closure(["b"], registered_pairs)
actual = pair_closure(["b"], actual_pairs)
assert "z" not in registered and "z" in actual

# An unsound extra edge over-approximates the actual closure.
true_without_spurious = pair_closure(["b"], registered_pairs)
spurious_pairs = registered_pairs | {("b", "z")}
spurious_registered = pair_closure(["b"], spurious_pairs)
assert "z" in spurious_registered and "z" not in true_without_spurious

print("Phase 02 SageMath exhaustive finite closure checks: PASS")
print("source subsets checked:", len(all_subsets))
print("nested monotonicity pairs checked:", nested_pairs)
print("maximum strict closure rounds:", max_rounds)
print("minimality, idempotence, soundness/coverage counterexamples: PASS")
