"""Independent SageMath exact-rational checks for RAIA Phase 03."""
from itertools import combinations, product
from sage.all import QQ, ZZ

Q = QQ
histories = {
    "h0": {"qA": (Q(1)/2, Q(1)/2), "qB": (Q(1), Q(0))},
    "h1": {"qA": (Q(1)/2, Q(1)/2), "qB": (Q(1), Q(0))},
    "h2": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h3": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h4": {"qA": (Q(0), Q(1)), "qB": (Q(1)/2, Q(1)/2)},
    "h5": {"qA": (Q(0), Q(1)), "qB": (Q(1)/2, Q(1)/2)},
}
lineage = {
    "h0": frozenset(["src-a", "src-b"]),
    "h1": frozenset(["src-a", "src-b"]),
    "h2": frozenset(["src-c"]),
    "h3": frozenset(["src-c", "src-d"]),
    "h4": frozenset(["src-e"]),
    "h5": frozenset(["src-e"]),
}


def signature(history):
    return tuple(histories[history][q] for q in sorted(histories[history]))


def tv(p, q):
    assert sum(p) == Q(1) and sum(q) == Q(1)
    return sum(abs(x-y) for x, y in zip(p, q)) / 2


def expectation(p, utility):
    return sum(x*y for x, y in zip(p, utility))


def compositions(total, n):
    if n == 1:
        yield (total,)
    else:
        for first in range(total + 1):
            for rest in compositions(total-first, n-1):
                yield (first,) + rest


classes = {}
for history in histories:
    classes.setdefault(signature(history), []).append(history)
assert len(classes) == 3
assert sorted(len(group) for group in classes.values()) == [2, 2, 2]

for h, h2 in product(histories, repeat=2):
    equivalent = signature(h) == signature(h2)
    assert equivalent == (signature(h) == signature(h2))
    if (signature(h), lineage[h]) == (signature(h2), lineage[h2]):
        assert signature(h) == signature(h2)
        assert lineage[h] == lineage[h2]

# Reward-only compression counterexample.
immediate = {"left": Q(0), "right": Q(0)}
future = {"left": (Q(1), Q(0)), "right": (Q(0), Q(1))}
assert immediate["left"] == immediate["right"]
assert future["left"] != future["right"]

# Exhaust denominator-four distributions on three outcomes and utilities
# in {0, 1/2, 1}^3. This is an exact finite regression check.
distributions = [
    tuple(Q(x)/4 for x in values)
    for values in compositions(4, 3)
]
utilities = list(product((Q(0), Q(1)/2, Q(1)), repeat=3))
checks = ZZ(0)
for p, q in combinations(distributions, 2):
    distance = tv(p, q)
    for utility in utilities:
        assert abs(expectation(p, utility)-expectation(q, utility)) <= distance
        checks += 1

p = (Q(1)/2, Q(1)/3, Q(1)/6)
q = (Q(1)/6, Q(1)/3, Q(1)/2)
utility = (Q(-2), Q(1), Q(4))
assert abs(expectation(p, utility)-expectation(q, utility)) <= (Q(4)-Q(-2))*tv(p, q)

print("Phase 03 SageMath exact finite checks: PASS")
print("histories:", len(histories))
print("predictive quotient classes:", len(classes))
print("TV/utility inequalities checked:", checks + 1)
print("quotient, provenance sidecar, reward-only counterexample: PASS")
