"""Independent SageMath exact-rational checks for Phase 01–02 resolutions.

Finite fixtures only. This does not validate a production RAIA model or
instrumentation/capture service.
"""
from itertools import combinations, product
from sage.all import QQ, Set


def tv(left, right):
    return sum(abs(a - b) for a, b in zip(left, right)) / QQ(2)


def apply_kernel(distribution, kernel):
    width = len(kernel[0])
    return tuple(
        sum(distribution[i] * kernel[i][j] for i in range(len(kernel)))
        for j in range(width)
    )


def closure(sources, relation):
    result = Set(sources)
    while True:
        additions = Set(
            target for source, target in relation if source in result
        )
        updated = result.union(additions)
        if updated == result:
            return result
        result = updated


def is_forward_closed(candidate, relation):
    return all(
        target in candidate for source, target in relation if source in candidate
    )


def powerset(items):
    return [
        Set(choice)
        for size in range(len(items) + 1)
        for choice in combinations(items, size)
    ]


def check_markov_perturbation():
    points = [QQ(0), (QQ(1) / QQ(2)), QQ(1)]
    distributions = [(p, 1 - p) for p in points]
    kernels = [(row0, row1) for row0 in distributions for row1 in distributions]
    checked = 0
    for mu, nu, kernel, alternate in product(
        distributions, distributions, kernels, kernels
    ):
        coefficient = max(tv(kernel[0], kernel[1]), QQ(0))
        perturbation = max(
            tv(kernel[i], alternate[i]) for i in range(2)
        )
        left = tv(apply_kernel(mu, kernel), apply_kernel(nu, alternate))
        right = coefficient * tv(mu, nu) + perturbation
        assert left <= right
        checked += 1
    return checked


def check_closure_envelopes_and_cost():
    universe = ("data", "feature", "model", "index", "deployment")
    certain = {
        ("data", "feature"),
        ("feature", "model"),
        ("model", "deployment"),
    }
    uncertain = {
        ("data", "index"),
        ("index", "deployment"),
    }
    upper = certain | uncertain
    actuals = [certain | set(choice) for choice in powerset(tuple(uncertain))]
    sources_all = powerset(universe)
    costs = {
        "data": QQ(5),
        "feature": QQ(2),
        "model": QQ(7),
        "index": QQ(3),
        "deployment": QQ(4),
    }
    envelopes = 0
    minima = 0

    for sources in sources_all:
        low = closure(sources, certain)
        high = closure(sources, upper)
        assert low.issubset(high)
        for actual in actuals:
            mid = closure(sources, actual)
            assert low.issubset(mid) and mid.issubset(high)
            envelopes += 1

        high_cost = sum(costs[item] for item in high)
        assert is_forward_closed(high, upper)
        for candidate in sources_all:
            if sources.issubset(candidate) and is_forward_closed(candidate, upper):
                assert high.issubset(candidate)
                assert high_cost <= sum(costs[item] for item in candidate)
                minima += 1
    return envelopes, minima


def check_dag_error_bound():
    old_a, old_b = QQ(1), QQ(2)
    new_a, new_b = (QQ(3) / QQ(2)), (QQ(3) / QQ(2))
    old_feature = old_a + 2 * old_b
    new_feature = new_a + 2 * new_b + (QQ(1) / QQ(100))
    old_model = 3 * old_feature + old_b
    new_model = 3 * new_feature + new_b + (QQ(1) / QQ(200))

    error_a = abs(new_a - old_a)
    error_b = abs(new_b - old_b)
    bound_feature = (QQ(1) / QQ(100)) + error_a + 2 * error_b
    bound_model = (QQ(1) / QQ(200)) + 3 * bound_feature + error_b
    assert abs(new_feature - old_feature) <= bound_feature
    assert abs(new_model - old_model) <= bound_model



def check_feedforward_intervention_sensitivity():
    # Final-layer intervention with s_i > 1. Empty downstream product = 1.
    s_i = QQ(2)
    weight, changed_weight, feature = QQ(1), QQ(0), QQ(1)
    actual = abs(s_i * weight * feature - s_i * changed_weight * feature)
    old_bound = abs(weight - changed_weight) * abs(feature)
    corrected = s_i * abs(weight - changed_weight) * abs(feature)
    assert actual == QQ(2)
    assert old_bound == QQ(1)
    assert actual > old_bound
    assert actual <= corrected

    # Non-final intervention, with a later layer multiplier (1/2)*2 = 1.
    s_i_nonfinal = QQ(3)
    downstream = (QQ(1) / QQ(2)) * QQ(2)
    actual_nonfinal = abs(s_i_nonfinal * (QQ(1) - QQ(0)) * downstream)
    old_nonfinal = abs(QQ(1) - QQ(0)) * downstream
    corrected_nonfinal = s_i_nonfinal * abs(QQ(1) - QQ(0)) * downstream
    assert actual_nonfinal == QQ(3)
    assert actual_nonfinal > old_nonfinal
    assert actual_nonfinal <= corrected_nonfinal
    return 2


def verify():
    sensitivity = check_feedforward_intervention_sensitivity()\n    markov = check_markov_perturbation()
    envelopes, minima = check_closure_envelopes_and_cost()
    check_dag_error_bound()

    print("Phase 01–02 SageMath open-problem checks: PASS")
    print("feed-forward activation sensitivity regression cases:", sensitivity)\n    print("Markov kernel perturbation inequalities:", markov)
    print("uncertain-edge closure envelopes:", envelopes)
    print("weighted closure minimality checks:", minima)
    print("DAG output-error propagation bound: PASS")


if __name__ == "__main__":
    verify()
