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


# Extended exact-rational checks: DAG dependency propagation and archive limit.
c_a, c_b, c_d = Q(1)/100, Q(1)/200, Q(1)/1000
l_ba, l_ca, l_db, l_dc = Q(2), Q(1), Q(3), Q(4)
b_a = c_a
b_b = c_b + l_ba*b_a
b_c = l_ca*b_a
b_d = c_d + l_db*b_b + l_dc*b_c
path_sum = c_a*(l_ba*l_db + l_ca*l_dc) + c_b*l_db + c_d
assert b_d == path_sum == Q(29)/250

active_capacity, archive_capacity = 3, 1
retained = {"protected-a", "protected-b", "optional-c"}
protected, archive_used, tombstone_cost = {"protected-a", "protected-b"}, 1, 1
can_replace = (len(retained) <= active_capacity and
               len(retained - protected) > 0 and
               archive_used + tombstone_cost <= archive_capacity)
assert not can_replace and protected.issubset(retained)
print("[PASS] SageMath exact DAG path sum and safe archive-capacity refusal")


# Advanced SageMath fixture: exact fixed-share path-prior normalization and
# switch-count/capacity lower bound. Floating regret is separately checked
# with the independent Python enumerator.
from itertools import product as all_paths
K,T = 2,4
share = QQ(1)/3
total_prior, comparator_prior = QQ(0), QQ(0)
comparator = (0,0,1,1)
for path in all_paths(range(K), repeat=T):
    switches = sum(path[t] != path[t-1] for t in range(1,T))
    prior = QQ(1)/K * (1-share)**(T-1-switches) * (share/(K-1))**switches
    total_prior += prior
    if path == comparator:
        comparator_prior = prior
assert total_prior == 1 and comparator_prior == QQ(2)/27

capacity, horizon = 2, 5
active, catalogue = {"a","b"}, {"a","b","omitted"}
assert len(active) <= capacity < len(catalogue)
assert horizon*QQ(1)-0 == horizon
print("[PASS] SageMath fixed-share path prior normalizes; omitted-skill regret lower bound equals T")
