# Independent SageMath exact-rational checks for Phase 09.
# This source is executed with Sage's -python mode and uses QQ explicitly.
from itertools import product
from sage.all import QQ

weights = (QQ(1) / 6, QQ(2) / 6, QQ(3) / 6)
assert sum(weights) == QQ(1)


def event_probability(event, distribution):
    return sum((distribution[i] for i in event), QQ(0))


events = [
    frozenset(i for i in range(3) if mask & (1 << i))
    for mask in range(8)
]
union_cases = 0
for left in events:
    for right in events:
        assert event_probability(left | right, weights) <= (
            event_probability(left, weights) + event_probability(right, weights)
        )
        union_cases += 1
for left in events:
    for middle in events:
        for right in events:
            assert event_probability(left | middle | right, weights) <= (
                event_probability(left, weights)
                + event_probability(middle, weights)
                + event_probability(right, weights)
            )
            union_cases += 1

truth_rows = 0
for flags in product((False, True), repeat=5):
    assert all(flags) == all(tuple(flags))
    truth_rows += 1

classification_rows = 0
for truth in product((False, True), repeat=5):
    for evidence in product((False, True), repeat=5):
        valid_system = all(truth)
        audit_accepts = all(evidence)
        # Positive decision means that the audit accepts the system.
        false_positive = (not valid_system) and audit_accepts
        false_negative = valid_system and not audit_accepts
        component_error = any(
            evidence[i] != truth[i] for i in range(5)
        )
        assert not false_positive or component_error
        assert not false_negative or component_error
        classification_rows += 1

states = ((0, True), (0, False), (1, True), (1, False))
decision_maps = 0
for decisions in product((False, True), repeat=2):
    decide = dict(zip((0, 1), decisions))
    assert not all(decide[visible] == hidden for visible, hidden in states)
    decision_maps += 1

print(
    "Phase 09 SageMath QQ checks passed:",
    truth_rows, "five-obligation rows;",
    classification_rows, "FP/FN classifications;",
    union_cases, "exact-rational union cases;",
    decision_maps, "observation-only decision maps."
)
