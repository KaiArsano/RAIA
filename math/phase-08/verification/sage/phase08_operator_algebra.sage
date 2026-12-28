# SageMath cross-check of the finite-set algebra.
from itertools import combinations, product

U = frozenset(range(3))
subsets = [frozenset(c) for r in range(4) for c in combinations(U, r)]

def T(F, N, state):
    A, B = state
    B2 = B | F
    return (A - F) | (N - B2), B2

checks = 0
for A, B, F1, N1, F2, N2 in product(subsets, repeat=6):
    s = (A, B)
    lhs = T(F2, N2, T(F1, N1, s))
    rhs = T(F1 | F2, N1 | N2, s)
    assert lhs == rhs
    assert T(F2, N2, T(F1, N1, s)) == T(F1, N1, T(F2, N2, s))
    checks += 1
assert checks == 262144
print("Phase 08 SageMath finite composition checks:", checks, "PASS")
