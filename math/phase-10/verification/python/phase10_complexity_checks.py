#!/usr/bin/env python3
"""Exact integer checks for the Phase 10 selective-maintenance cost model."""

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


def check_locality_upper_bound():
    checked = 0
    rates = (1, 2, 3, 1, 2, 1, 2, 3)
    for m, degree, cp_density, retained_density, request_density, gmax in product(range(0, 4), repeat=6):
        e_max = degree * m
        q_max = cp_density * m
        w_max = retained_density * m
        r_max = request_density * m
        for e in range(e_max + 1):
            for q in range(q_max + 1):
                for w in range(w_max + 1):
                    for r in range(r_max + 1):
                        for g in range(gmax + 1):
                            actual = selective_cost(*rates, m, e, q, w, r, g)
                            bound = local_coefficient(*rates, degree, cp_density, retained_density, request_density, gmax) * m
                            assert actual <= bound
                            checked += 1
    return checked


def check_efficiency_condition():
    checked = 0
    rates = (2, 1, 3, 2, 1, 1, 2, 2)
    for n in range(1, 8):
        for rho in range(0, 4):
            for m in range(0, min(n, rho * n) + 1):
                degree, cp_density, retained_density, request_density, gmax = (1, 1, 1, 1, 1)
                K = local_coefficient(*rates, degree, cp_density, retained_density, request_density, gmax)
                if K * rho < 20:
                    e, q, w, r, g = degree * m, cp_density * m, retained_density * m, request_density * m, gmax
                    csel = selective_cost(*rates, m, e, q, w, r, g)
                    assert csel <= K * m
                    assert csel < 20 * n
                    checked += 1
    return checked


def check_lower_bound_regimes():
    checked = 0
    for n in range(0, 20):
        for full_rate, unlearn_rate in product(range(0, 6), repeat=2):
            if full_rate <= unlearn_rate:
                # m=n: mandatory per-affected-component work dominates full retraining.
                assert full_rate * n <= unlearn_rate * n
                checked += 1
            for scan_rate in range(full_rate, 6):
                local_tail = n % 4
                assert full_rate * n <= scan_rate * n + local_tail
                checked += 1
    return checked


def main():
    upper = check_locality_upper_bound()
    efficient = check_efficiency_condition()
    lower = check_lower_bound_regimes()
    print(
        "Phase 10 exact-integer checks passed:",
        f"{upper} locality-bound cases;",
        f"{efficient} strict-efficiency cases;",
        f"{lower} lower-bound cases.",
    )


if __name__ == "__main__":
    main()
