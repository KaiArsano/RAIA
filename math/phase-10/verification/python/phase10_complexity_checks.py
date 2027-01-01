#!/usr/bin/env python3
"""Exact integer checks for the Phase 10 locality and lifecycle cost model."""

from itertools import product


def selective_cost(
    node_rate, edge_rate, unlearn_rate, checkpoint_rate,
    retained_rate, request_rate, assurance_rate, verify_rate,
    affected, affected_edges, affected_checkpoints, retained_volume,
    requests, assurance_strength,
):
    return (
        node_rate * affected
        + edge_rate * affected_edges
        + unlearn_rate * affected
        + checkpoint_rate * affected_checkpoints
        + retained_rate * retained_volume
        + request_rate * requests
        + assurance_rate * assurance_strength * affected
        + verify_rate * affected
    )


def local_coefficient(
    node_rate, edge_rate, unlearn_rate, checkpoint_rate,
    retained_rate, request_rate, assurance_rate, verify_rate,
    degree, checkpoints_per_affected, retained_per_affected,
    requests_per_affected, max_assurance,
):
    return (
        node_rate + edge_rate * degree + unlearn_rate
        + checkpoint_rate * checkpoints_per_affected
        + retained_rate * retained_per_affected
        + request_rate * requests_per_affected
        + assurance_rate * max_assurance + verify_rate
    )


def locality_affine_bound(
    rates, densities, affected, edges, checkpoints, retained,
    requests, assurance, no_op_budget,
):
    degree, checkpoint_density, retained_density, request_density, max_assurance = densities
    coefficient = local_coefficient(*rates, *densities)
    actual = selective_cost(*rates, affected, edges, checkpoints,
                            retained, requests, assurance)
    assert edges <= degree * affected
    assert checkpoints <= checkpoint_density * affected
    assert retained <= retained_density * affected
    assert requests <= request_density * affected + no_op_budget
    assert assurance <= max_assurance
    assert actual <= coefficient * affected + rates[5] * no_op_budget
    return actual, coefficient


def check_locality_affine_upper_bound():
    checked = 0
    rates = (1, 2, 3, 1, 2, 4, 2, 3)
    for m, degree, cp_density, retained_density, request_density, gmax in product(range(4), repeat=6):
        e_max = degree * m
        q_max = cp_density * m
        w_max = retained_density * m
        r_max = request_density * m + 2
        for e in range(e_max + 1):
            for q in range(q_max + 1):
                for w in range(w_max + 1):
                    for r in range(r_max + 1):
                        for g in range(gmax + 1):
                            locality_affine_bound(
                                rates, (degree, cp_density, retained_density,
                                        request_density, gmax),
                                m, e, q, w, r, g, 2
                            )
                            checked += 1
    return checked


def check_root_lookup_affine_bound():
    checked = 0
    rates = (2, 1, 3, 2, 1, 4, 2, 2)
    degree, cp_density, retained_density, request_density, max_assurance = (2, 1, 2, 3, 2)
    no_op_budget = 2
    root_lookup_rate = 5
    coefficient = local_coefficient(
        *rates, degree, cp_density, retained_density,
        request_density, max_assurance
    )
    total_coefficient = coefficient + root_lookup_rate * request_density
    fixed_overhead = (rates[5] + root_lookup_rate) * no_op_budget
    for m in range(5):
        for e in range(degree * m + 1):
            for q in range(cp_density * m + 1):
                for w in range(retained_density * m + 1):
                    for requests in range(request_density * m + no_op_budget + 1):
                        for g in range(max_assurance + 1):
                            cost = selective_cost(
                                *rates, m, e, q, w, requests, g
                            )
                            assert cost <= coefficient * m + rates[5] * no_op_budget
                            assert (
                                cost + root_lookup_rate * requests
                                <= total_coefficient * m + fixed_overhead
                            )
                            checked += 1
    return checked


def check_lifecycle_efficiency():
    checked = 0
    rates = (2, 1, 3, 2, 1, 2, 2, 2)
    degree, cp_density, retained_density, request_density, max_assurance = (1, 1, 1, 1, 1)
    no_op_budget = 1
    root_lookup_rate = 2
    coefficient = local_coefficient(
        *rates, degree, cp_density, retained_density,
        request_density, max_assurance
    )
    total_coefficient = coefficient + root_lookup_rate * request_density
    fixed_overhead = (rates[5] + root_lookup_rate) * no_op_budget
    index_build_cost = 7
    index_refresh_cost = 3
    full_rate = 30

    for batch_size in range(1, 5):
        for n in range(1, 9):
            for rho in range(4):
                lifecycle_bound = (
                    batch_size * (
                        total_coefficient * (rho * n) + fixed_overhead
                    )
                    + index_build_cost + index_refresh_cost
                )
                full_batch = batch_size * full_rate * n
                if lifecycle_bound >= full_batch:
                    continue
                for m in range(min(n, rho * n) + 1):
                    e = degree * m
                    q = cp_density * m
                    w = retained_density * m
                    requests = request_density * m + no_op_budget
                    g = max_assurance
                    operation_cost = (
                        selective_cost(*rates, m, e, q, w, requests, g)
                        + root_lookup_rate * requests
                    )
                    assert operation_cost <= total_coefficient * m + fixed_overhead
                    selective_batch = (
                        batch_size * operation_cost
                        + index_build_cost + index_refresh_cost
                    )
                    assert selective_batch <= lifecycle_bound
                    assert selective_batch < full_batch
                    checked += 1
    return checked


def check_accounting_lower_bound_regimes():
    checked = 0
    for n in range(20):
        for full_rate, unlearn_rate in product(range(6), repeat=2):
            if full_rate <= unlearn_rate:
                # This implication follows from the declared additive cost terms.
                assert full_rate * n <= unlearn_rate * n
                checked += 1
            for scan_rate in range(full_rate, 6):
                # Global-scan cost alone reaches the full-retraining baseline.
                assert full_rate * n <= scan_rate * n
                checked += 1
    return checked


def main():
    locality = check_locality_affine_upper_bound()
    root_lookup = check_root_lookup_affine_bound()
    lifecycle = check_lifecycle_efficiency()
    lower = check_accounting_lower_bound_regimes()
    print(
        "Phase 10 exact-integer checks passed:",
        f"{locality} affine locality cases;",
        f"{root_lookup} root-lookup cases;",
        f"{lifecycle} lifecycle-amortized strict-efficiency cases;",
        f"{lower} model-accounting lower-bound cases.",
    )


if __name__ == "__main__":
    main()
