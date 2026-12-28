# Exact rational cross-checks; not a system-level proof.
from sage.all import QQ

def tv(p, q):
    keys = set(p).union(q)
    assert sum(p.values()) == 1 and sum(q.values()) == 1
    return sum(abs(p.get(k, QQ(0))-q.get(k, QQ(0))) for k in keys) / 2

clean = {"a": QQ(1)/2, "b": QQ(1)/2}
near = {"a": QQ(3)/5, "b": QQ(2)/5}
assert tv(clean, clean) == 0
assert tv(clean, near) == QQ(1)/10
print("Phase 07 SageMath exact finite checks: PASS")
