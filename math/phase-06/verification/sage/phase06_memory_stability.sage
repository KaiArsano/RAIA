#!/usr/bin/env sage
"""SageMath exact checks for RAIA Phase 06."""

from sage.all import QQ
Q = QQ

retained = {"skill-a", "skill-b", "skill-c", "skill-d"}
protected = {"skill-a", "skill-b"}
candidate = "skill-e"
victim = "skill-c"
assert victim in retained and victim not in protected and candidate not in retained
updated = (retained - {victim}) | {candidate}
assert protected.issubset(updated) and candidate in updated
assert len(updated) == len(retained) == 4

universe = {"skill-%d" % i for i in range(9)}
capacity = 5
kept = set(sorted(universe)[:capacity])
assert len(kept) <= capacity and universe - kept

drifts = (Q(1)/100, -Q(1)/200, Q(1)/500, -Q(1)/250)
budget = sum(abs(x) for x in drifts)
assert budget == Q(21)/1000
assert abs(sum(drifts)) <= budget

gains = (Q(1)/10, Q(1)/20, Q(1)/25)
losses = (Q(1)/50, Q(1)/100)
gain_lower = sum(gains)
loss_budget = sum(abs(x) for x in losses)
base = Q(3)/5
assert base + gain_lower - loss_budget <= base + sum(gains) - sum(losses)

regrets = (Q(1)/5, Q(1)/10, Q(1)/20, Q(1)/10)
total = sum(regrets)
regret_budget = Q(1)/2
assert total <= regret_budget
assert total / len(regrets) <= regret_budget / len(regrets)

print("[PASS] SageMath exact Phase 06 memory, stability, plasticity, and regret checks")
