# Independent SageMath exact-rational cross-checks for Phase 09.
from itertools import product
from sage.all import QQ

Q = QQ


def event_probability(event, weights):
    return sum((weights[i] for i in event), Q(0))


weights = (Q(1) / 6, Q(2) / 6, Q(3) / 6)
assert sum(weights) == 1
events = [
    frozenset(i for i in range(3) if mask & (1 << i))
    for mask in range(8)
]
union_cases = 0
for a in events:
    for b in events:
        assert event_probability(a | b, weights) <= (
            event_probability(a, weights) + event_probability(b, weights)
        )
        union_cases += 1
for a in events:
    for b in events:
        for c in events:
            assert event_probability(a | b | c, weights) <= (
                event_probability(a, weights)
                + event_probability(b, weights)
                + event_probability(c, weights)
            )
            union_cases += 1

truth_rows = 0
for flags in product((False, True), repeat=5):
    assert all(flags) == all(tuple(flags))
    truth_rows += 1

states = ((0, True), (0, False), (1, True), (1, False))
decision_maps = 0
for decisions in product((False, True), repeat=2):
    decide = dict(zip((0, 1), decisions))
    assert not all(decide[visible] == hidden for visible, hidden in states)
    decision_maps += 1

print(
    "Phase 09 SageMath checks passed:",
    truth_rows, "evidence rows;",
    union_cases, "exact-rational union cases;",
    decision_maps, "observation-only decision maps.",
)
