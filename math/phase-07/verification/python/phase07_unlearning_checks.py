#!/usr/bin/env python3
"""Exact finite fixtures; not a proof of a deployed implementation."""
from fractions import Fraction as Q

def tv(p, q):
    keys = set(p) | set(q)
    assert sum(p.values(), Q(0)) == 1
    assert sum(q.values(), Q(0)) == 1
    assert all(v >= 0 for v in p.values())
    assert all(v >= 0 for v in q.values())
    return sum((abs(p.get(k, Q(0)) - q.get(k, Q(0))) for k in keys), Q(0)) / 2

clean = {"a": Q(1, 2), "b": Q(1, 2)}
same = {"a": Q(1, 2), "b": Q(1, 2)}
near = {"a": Q(3, 5), "b": Q(2, 5)}
assert tv(clean, same) == 0
assert tv(clean, near) == Q(1, 10)

# Same visible marginal, different hidden persistent state.
clean_full = {(0, 0): Q(1)}
post_full = {(0, 1): Q(1)}
clean_visible = {0: Q(1)}
post_visible = {0: Q(1)}
assert tv(clean_visible, post_visible) == 0
assert tv(clean_full, post_full) == 1

score = {("a",): Q(1), ("b",): Q(0)}
mu = {("a",): Q(1, 2), ("b",): Q(1, 2)}
nu = {("a",): Q(3, 5), ("b",): Q(2, 5)}
expect = lambda law: sum(law[x] * score[x] for x in law)
assert abs(expect(mu) - expect(nu)) <= tv(mu, nu)
print("Phase 07 exact finite checks: PASS")
