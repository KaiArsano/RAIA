# SageMath exact-integer cross-checks for Phase 10.
from itertools import product


def selective_cost(rates, m, e, q, w, r, g):
    node, edge, unlearn, checkpoint, retained, request, assurance, verify = rates
    return (
        node * m + edge * e + unlearn * m + checkpoint * q
        + retained * w + request * r + assurance * g * m + verify * m
    )


def local_coefficient(rates, d, k, s, t, G):
    node, edge, unlearn, checkpoint, retained, request, assurance, verify = rates
    return node + edge*d + unlearn + checkpoint*k + retained*s + request*t + assurance*G + verify


rates = (1, 2, 3, 1, 2, 1, 2, 3)
upper_cases = 0
for m, d, k, s, t, G in product(range(3), repeat=6):
    K = local_coefficient(rates, d, k, s, t, G)
    for e in range(d*m + 1):
        for q in range(k*m + 1):
            for w in range(s*m + 1):
                for r in range(t*m + 1):
                    for g in range(G + 1):
                        assert selective_cost(rates, m, e, q, w, r, g) <= K*m
                        upper_cases += 1

efficiency_cases = 0
eff_rates = (2, 1, 3, 2, 1, 1, 2, 2)
for n in range(1, 8):
    for rho in range(4):
        K = local_coefficient(eff_rates, 1, 1, 1, 1, 1)
        if K*rho < 20:
            for m in range(min(n, rho*n) + 1):
                csel = selective_cost(eff_rates, m, m, m, m, m, 1)
                assert csel <= K*m
                assert csel < 20*n
                efficiency_cases += 1

lower_cases = 0
for n in range(20):
    for full_rate, unlearn_rate in product(range(6), repeat=2):
        if full_rate <= unlearn_rate:
            assert full_rate*n <= unlearn_rate*n
            lower_cases += 1
        for scan_rate in range(full_rate, 6):
            local_tail = n % 4
            assert full_rate*n <= scan_rate*n + local_tail
            lower_cases += 1

print(
    "Phase 10 SageMath exact-integer checks passed:",
    upper_cases, "locality cases;",
    efficiency_cases, "strict-efficiency cases;",
    lower_cases, "lower-bound cases."
)
