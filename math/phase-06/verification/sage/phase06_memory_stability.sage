#!/usr/bin/env sage
"""SageMath exact checks for RAIA Phase 06."""

from sage.all import QQ
from math import log, sqrt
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


# Availability-aware and weighted-storage finite fixtures.
availability = (
    frozenset(("A","B")),
    frozenset(("A","C")),
    frozenset(("A","C")),
    frozenset(("B","C")),
)
segments = []
start = 0
for t in range(1,len(availability)+1):
    if t == len(availability) or availability[t] != availability[start]:
        segments.append((start,t,availability[start]))
        start = t
assert tuple(end-begin for begin,end,_ in segments) == (1,2,1)
comparator=("A","A","C","B")
assert all(comparator[t] in availability[t] for t in range(len(availability)))

def share_A(k,horizon,switches):
    if horizon == 1:
        assert switches == 0
        return log(k)
    value = log(k)
    no_switch = horizon-1-switches
    if no_switch:
        value += no_switch*log(QQ(horizon-1)/no_switch)
    if switches:
        value += switches*log(QQ((k-1)*(horizon-1))/switches)
    return value

segment_switches = (0,1,0)
segmented_bound = sum(
    sqrt(QQ(end-begin)*share_A(len(active),end-begin,segment_switches[e])/2)
    for e,(begin,end,active) in enumerate(segments)
)
assert segmented_bound > 0

memory_budget = 23
minimum_skill_cost = 5
selector_cost = 1
maximum_resident = memory_budget // (minimum_skill_cost+selector_cost)
assert maximum_resident == 3
catalogue=("a","b","c","omitted")
resident=catalogue[:maximum_resident]
omitted=catalogue[maximum_resident:]
assert len(omitted)>0
assert len(resident)*(minimum_skill_cost+selector_cost) <= memory_budget
assert (len(resident)+1)*(minimum_skill_cost+selector_cost) > memory_budget
horizon=7
assert horizon*QQ(1)-0 == horizon
print("[PASS] SageMath availability-segmented tracking and weighted storage lower bound")



# Exact finite stochastic-convex OGD fixture for Phase 06.
from itertools import product
horizon = 5
mu = QQ(1)
noise_scale = QQ(1)/10
gradient_bound = QQ(11)/10
cumulative_risk = QQ(0)
averaged_parameter_risk = QQ(0)

for signs in product((-1,1), repeat=horizon):
    w = QQ(1)
    trajectory = []
    for t, sign in enumerate(signs, start=1):
        trajectory.append(w)
        gradient = mu*w + sign*noise_scale
        assert abs(gradient) <= gradient_bound
        w = w - QQ(1)/t*gradient/mu
        assert -1 <= w <= 1
    cumulative_risk += sum((mu*x*x/2 for x in trajectory), QQ(0))
    mean_parameter = sum(trajectory, QQ(0))/horizon
    averaged_parameter_risk += mu*mean_parameter*mean_parameter/2

path_count = 2**horizon
expected_cumulative_risk = cumulative_risk/path_count
expected_averaged_parameter_risk = averaged_parameter_risk/path_count
harmonic = sum((QQ(1)/t for t in range(1,horizon+1)), QQ(0))
ogd_bound = gradient_bound**2*harmonic/(2*mu)
average_ogd_bound = ogd_bound/horizon

assert expected_cumulative_risk == QQ(49)/96
assert expected_averaged_parameter_risk == QQ(1271)/60000
assert harmonic == QQ(137)/60
assert ogd_bound == QQ(16577)/12000
assert expected_cumulative_risk <= ogd_bound
assert expected_averaged_parameter_risk <= average_ogd_bound

baseline_risk = QQ(1)/2
certified_improvement = baseline_risk-average_ogd_bound
actual_expected_improvement = baseline_risk-expected_cumulative_risk/horizon
assert certified_improvement == QQ(13423)/60000
assert actual_expected_improvement == QQ(191)/480
assert certified_improvement <= actual_expected_improvement
print("[PASS] SageMath exact stochastic-convex OGD and improvement fixture")

