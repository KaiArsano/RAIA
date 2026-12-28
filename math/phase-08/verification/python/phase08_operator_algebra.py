#!/usr/bin/env python3
"""Exact finite-set checks for Phase 08; not a proof of a deployed system."""
from itertools import combinations, product

UNIVERSE = frozenset(range(3))

def powerset(xs):
    xs = tuple(xs)
    return [frozenset(c) for r in range(len(xs) + 1)
            for c in combinations(xs, r)]

SUBSETS = powerset(UNIVERSE)

def transition(F, N, state):
    active, blocked = state
    blocked_new = blocked | F
    active_new = (active - F) | (N - blocked_new)
    return active_new, blocked_new

def aggregate(F1, N1, F2, N2):
    return F1 | F2, N1 | N2

# 8^2 states times 8^4 operation-set choices = 262,144 cases.
composition_checks = 0
for A, B, F1, N1, F2, N2 in product(SUBSETS, repeat=6):
    initial = (A, B)
    lhs = transition(F2, N2, transition(F1, N1, initial))
    F, N = aggregate(F1, N1, F2, N2)
    rhs = transition(F, N, initial)
    assert lhs == rhs
    assert transition(F2, N2, transition(F1, N1, initial)) == \
           transition(F1, N1, transition(F2, N2, initial))
    composition_checks += 1
assert composition_checks == 262_144

idempotence_checks = 0
for A, B, F, N in product(SUBSETS, repeat=4):
    state = (A, B)
    once = transition(F, N, state)
    assert transition(F, N, once) == once
    idempotence_checks += 1
assert idempotence_checks == 4_096

consistency_checks = 0
for A, B, F, N in product(SUBSETS, repeat=4):
    if A.isdisjoint(B):
        once = transition(F, N, (A, B))
        assert once[0].isdisjoint(once[1])
        assert B <= once[1]
        consistency_checks += 1
assert consistency_checks == 1_728

# Same-slot assignments are outside the artifact-set algebra and need conflict semantics.
def write_slot(mapping, slot, value):
    out = dict(mapping)
    out[slot] = value
    return out

initial_slots = {"skill-alpha": "v0"}
left = write_slot(write_slot(initial_slots, "skill-alpha", "v1"),
                  "skill-alpha", "v2")
right = write_slot(write_slot(initial_slots, "skill-alpha", "v2"),
                   "skill-alpha", "v1")
assert left != right
assert left["skill-alpha"] == "v2"
assert right["skill-alpha"] == "v1"

print("Phase 08 composition checks:", composition_checks, "PASS")
print("Phase 08 idempotence checks:", idempotence_checks, "PASS")
print("Phase 08 consistency checks:", consistency_checks, "PASS")
print("Phase 08 same-slot conflict counterexample: PASS")
