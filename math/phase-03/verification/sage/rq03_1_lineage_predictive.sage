# SageMath exact probability checks for RAIA RQ03-1.
# This is a mathematical fixture, not an implementation or benchmark.
from sage.all import QQ, RR, log
from itertools import product

def H(pmf):
    assert sum(pmf.values()) == 1
    assert all(p >= 0 for p in pmf.values())
    return -sum(RR(p) * log(RR(p), 2) for p in pmf.values() if p)

def marginals(joint):
    ps, pl = {}, {}
    for (s,l), p in joint.items():
        ps[s] = ps.get(s, QQ(0)) + p
        pl[l] = pl.get(l, QQ(0)) + p
    return ps, pl

def h_s_given_l(joint):
    _, pl = marginals(joint)
    ans = RR(0)
    for l, p_l in pl.items():
        cond = {s:p/p_l for (s,ll),p in joint.items() if ll == l}
        ans += RR(p_l) * H(cond)
    return ans

def check(joint):
    ps, pl = marginals(joint)
    hj, hl, hs_l, hs = H(joint), H(pl), h_s_given_l(joint), H(ps)
    assert abs(hj - hl - hs_l) < RR(1e-12)
    return hj, hl, hs_l, hs

# Perfect correlation: conditional independence holds, but separate marginal
# coding is one bit wasteful.
perfect = {(0,0):QQ(1)/2, (1,1):QQ(1)/2}
hp, hlp, hsp_l, hsp = check(perfect)
assert hp == 1 and hlp + hsp == 2 and hsp_l == 0

# Independent uniform bits.
independent = {(s,l):QQ(1)/4 for s,l in product((0,1), repeat=2)}
hi, hli, hsi_l, hsi = check(independent)
assert hi == 2 and hli + hsi_l == 2 and hsi_l == 1

# Partial correlation on three equally likely pairs.
partial = {(0,0):QQ(1)/3, (0,1):QQ(1)/3, (1,1):QQ(1)/3}
ht, hlt, hst_l, _ = check(partial)
assert abs(ht - log(RR(3), 2)) < RR(1e-12)

# Query switching: same current query and lineage; later query separates.
h0, h1 = 0, 1
lineage = {h0:"same", h1:"same"}
q0 = {h0:(1,0), h1:(1,0)}
q1 = {h0:(1,0), h1:(0,1)}
assert q0[h0] == q0[h1] and lineage[h0] == lineage[h1]
assert q1[h0] != q1[h1]

print("RQ03-1 SageMath rational-probability checks: PASS")
print("H(S,L), perfect correlation:", hp, "; separate marginals:", hsp+hlp)
print("H(S,L), independent:", hi, "; conditional chain:", hli+hsi_l)
print("H(S,L), partial correlation:", ht, "; conditional chain:", hlt+hst_l)
print("query switching counterexample: PASS")
