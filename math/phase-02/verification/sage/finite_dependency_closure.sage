"""Independent SageMath finite-set check for Phase 02 closure semantics.

Run with Sage's Python interpreter (the workflow selects the Sage executable
as Docker entrypoint). This is a synthetic mathematical check only.
"""

from sage.all import Set, ZZ


edges = [
    (Set(["a", "b"]), "c"),
    (Set(["c"]), "d"),
    (Set(["e", "f"]), "g"),
    (Set(["d", "g"]), "h"),
    (Set(["h"]), "a"),
]
sources = Set(["b"])


def closure(seed, hyperedges):
    current = Set(seed)
    while True:
        additions = Set(
            output
            for inputs, output in hyperedges
            if len(inputs.intersection(current)) > 0
        )
        updated = current.union(additions)
        if updated == current:
            return current
        current = updated


result = closure(sources, edges)
expected = Set(["a", "b", "c", "d", "h"])

assert result == expected, (result, expected)
assert "g" not in result
assert closure(result, edges) == result

# Independent monotonicity check.
larger_result = closure(Set(["b", "e"]), edges)
assert result.issubset(larger_result)

# Verify the finite closure cardinality in Sage's exact integer ring.
assert ZZ(len(result)) == ZZ(5)

print("Phase 02 SageMath finite dependency-closure checks: PASS")
print("closure:", sorted(result))
