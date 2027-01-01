# SageMath ZZ cross-checks for the Phase 10 locality/lifecycle model.
# The arithmetic functions coerce inputs into Sage's exact integer ring.
from itertools import product
from sage.all import ZZ


def selective_cost(rates, m, e, q, w, r, g):
    node, edge, unlearn, checkpoint, retained, request, assurance, verify = (
        ZZ(value) for value in rates
    )
    m, e, q, w, r, g = (ZZ(value) for value in (m, e, q, w, r, g))
    return (
        node * m + edge * e + unlearn * m + checkpoint * q
        + retained * w + request * r + assurance * g * m + verify * m
    )


def local_coefficient(rates, d, k, s, t, G):
    node, edge, unlearn, checkpoint, retained, request, assurance, verify = (
        ZZ(value) for value in rates
    )
    d, k, s, t, G = (ZZ(value) for value in (d, k, s, t, G))
    return node + edge*d + unlearn + checkpoint*k + retained*s + request*t + assurance*G + verify


def check_locality_affine():
    rates = (1, 2, 3, 1, 2, 4, 2, 3)
    no_op_budget = ZZ(2)
    checked = 0
    for m, d, k, s, t, G in product(range(3), repeat=6):
        K = local_coefficient(rates, d, k, s, t, G)
        for e in range(d*m + 1):
            for q in range(k*m + 1):
                for w in range(s*m + 1):
                    for r in range(t*m + int(no_op_budget) + 1):
                        for g in range(G + 1):
                            actual = selective_cost(rates, m, e, q, w, r, g)
                            upper = (
                                K * ZZ(m)
                                + ZZ(rates[5]) * no_op_budget
                            )
                            assert actual <= upper
                            checked += 1
    return checked


def check_root_lookup_bound():
    rates = (2, 1, 3, 2, 1, 4, 2, 2)
    d, k, s, t, G = (ZZ(2), ZZ(1), ZZ(2), ZZ(3), ZZ(2))
    no_op_budget = ZZ(2)
    root_rate = ZZ(5)
    K = local_coefficient(rates, d, k, s, t, G)
    total_K = K + root_rate * t
    fixed = (ZZ(rates[5]) + root_rate) * no_op_budget
    checked = 0
    for m in range(5):
        for e in range(int(d)*m + 1):
            for q in range(int(k)*m + 1):
                for w in range(int(s)*m + 1):
                    for r in range(int(t)*m + int(no_op_budget) + 1):
                        for g in range(int(G) + 1):
                            cost = selective_cost(rates, m, e, q, w, r, g)
                            total = cost + root_rate * ZZ(r)
                            assert total <= total_K * ZZ(m) + fixed
                            checked += 1
    return checked


def check_lifecycle_amortization():
    rates = (2, 1, 3, 2, 1, 2, 2, 2)
    d, k, s, t, G = (ZZ(1), ZZ(1), ZZ(1), ZZ(1), ZZ(1))
    no_op_budget = ZZ(1)
    root_rate = ZZ(2)
    K = local_coefficient(rates, d, k, s, t, G)
    total_K = K + root_rate * t
    fixed = (ZZ(rates[5]) + root_rate) * no_op_budget
    index_build = ZZ(7)
    index_refresh = ZZ(3)
    full_rate = ZZ(30)
    checked = 0

    for B in range(1, 5):
        for n in range(1, 9):
            for rho in range(4):
                lifecycle_bound = (
                    ZZ(B) * (total_K * (ZZ(rho) * ZZ(n)) + fixed)
                    + index_build + index_refresh
                )
                full_batch = ZZ(B) * full_rate * ZZ(n)
                if lifecycle_bound >= full_batch:
                    continue
                for m in range(min(n, rho*n) + 1):
                    e = int(d) * m
                    q = int(k) * m
                    w = int(s) * m
                    r = int(t) * m + int(no_op_budget)
                    g = int(G)
                    operation = (
                        selective_cost(rates, m, e, q, w, r, g)
                        + root_rate * ZZ(r)
                    )
                    assert operation <= total_K * ZZ(m) + fixed
                    selective_batch = (
                        ZZ(B) * operation + index_build + index_refresh
                    )
                    assert selective_batch <= lifecycle_bound
                    assert selective_batch < full_batch
                    checked += 1
    return checked


def check_accounting_lower_bounds():
    checked = 0
    for n in range(20):
        for full_rate, unlearn_rate in product(range(6), repeat=2):
            if full_rate <= unlearn_rate:
                assert ZZ(full_rate) * ZZ(n) <= ZZ(unlearn_rate) * ZZ(n)
                checked += 1
            for scan_rate in range(full_rate, 6):
                assert ZZ(full_rate) * ZZ(n) <= ZZ(scan_rate) * ZZ(n)
                checked += 1
    return checked


locality = check_locality_affine()
root_lookup = check_root_lookup_bound()
lifecycle = check_lifecycle_amortization()
lower = check_accounting_lower_bounds()

print(
    "Phase 10 SageMath ZZ checks passed:",
    locality, "affine locality cases;",
    root_lookup, "root-lookup cases;",
    lifecycle, "lifecycle-amortized strict-efficiency cases;",
    lower, "model-accounting lower-bound cases."
)
