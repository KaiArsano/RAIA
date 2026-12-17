#!/usr/bin/env python3
"""Exact finite checks for RAIA Phase 04.

Only rational arithmetic is used. These checks verify finite fixtures and
algebraic identities; they are not proofs of the general causal theorems.
"""

from fractions import Fraction as Q
from itertools import product


def observed_pair(model: int, u: int) -> tuple[int, int]:
    """A=U; Model 1 has Y=A; Model 2 has Y=U."""
    a = u
    y = a if model == 1 else u
    return a, y


def average_interventional_effect(model: int) -> Q:
    """Exact average effect over U in {0,1} under interventions A=1 and A=0."""
    effects = []
    for u in (0, 1):
        y1 = 1 if model == 1 else u
        y0 = 0 if model == 1 else u
        effects.append(Q(y1 - y0))
    return sum(effects, Q(0)) / 2


def check_nonidentifiability() -> None:
    for u in (0, 1):
        assert observed_pair(1, u) == observed_pair(2, u)
    assert average_interventional_effect(1) == 1
    assert average_interventional_effect(2) == 0
    print("[PASS] observationally identical SCMs have different ATEs (1 versus 0)")


def check_confounding_fixture() -> None:
    # X ~ Bernoulli(1/2), P(A=1|X=1)=4/5, P(A=1|X=0)=1/5, and Y=X.
    p_x1_a1 = Q(1, 2) * Q(4, 5)
    p_x0_a1 = Q(1, 2) * Q(1, 5)
    p_x1_a0 = Q(1, 2) * Q(1, 5)
    p_x0_a0 = Q(1, 2) * Q(4, 5)

    p_a1 = p_x1_a1 + p_x0_a1
    p_a0 = p_x1_a0 + p_x0_a0
    mean_y_a1 = p_x1_a1 / p_a1
    mean_y_a0 = p_x1_a0 / p_a0
    observed_difference = mean_y_a1 - mean_y_a0

    # Under do(A=a), Y=X for either a. Compute both intervention means.
    p_x1 = Q(1, 2)
    mean_y_do_a1 = p_x1
    mean_y_do_a0 = p_x1
    causal_effect = mean_y_do_a1 - mean_y_do_a0

    # Under Y=X, both treatment-specific conditional means equal x.
    mean_y_a1_given_x = {x: Q(x) for x in (0, 1)}
    mean_y_a0_given_x = {x: Q(x) for x in (0, 1)}
    adjusted_effect = sum(
        (
            Q(1, 2) * (mean_y_a1_given_x[x] - mean_y_a0_given_x[x])
            for x in (0, 1)
        ),
        Q(0),
    )

    assert mean_y_a1 == Q(4, 5)
    assert mean_y_a0 == Q(1, 5)
    assert observed_difference == Q(3, 5)
    assert mean_y_do_a1 == mean_y_do_a0 == Q(1, 2)
    assert causal_effect == adjusted_effect == 0
    assert Q(0) < Q(1, 5) < Q(1)
    assert Q(0) < Q(4, 5) < Q(1)
    print("[PASS] confounded association is 3/5 while causal and adjusted effects are 0")


def ht_score(p: Q, y0: Q, y1: Q, assignment: int) -> Q:
    assert Q(0) < p < Q(1)
    if assignment == 1:
        return y1 / p
    if assignment == 0:
        return -y0 / (1 - p)
    raise ValueError("assignment must be 0 or 1")


def ht_expectation(p: Q, y0: Q, y1: Q) -> Q:
    return p * ht_score(p, y0, y1, 1) + (1 - p) * ht_score(p, y0, y1, 0)


def check_unit_ht_identity() -> None:
    for p in (Q(1, 5), Q(1, 3), Q(1, 2), Q(2, 3), Q(4, 5)):
        for y0, y1 in product((Q(0), Q(1, 3), Q(1)), repeat=2):
            assert ht_expectation(p, y0, y1) == y1 - y0
    print("[PASS] exact Horvitz–Thompson expectation identity")


def check_joint_design_unbiasedness() -> None:
    potential = (
        (Q(0), Q(1)),
        (Q(1, 3), Q(1)),
        (Q(1), Q(0)),
        (Q(1, 4), Q(3, 4)),
    )
    probabilities = (Q(1, 3), Q(1, 2), Q(2, 3), Q(3, 4))
    n = len(potential)
    sate = sum((y1 - y0 for y0, y1 in potential), Q(0)) / n

    expected_estimator = Q(0)
    assignment_mass = Q(0)
    for assignments in product((0, 1), repeat=n):
        probability = Q(1)
        scores = []
        for i, assignment in enumerate(assignments):
            p = probabilities[i]
            probability *= p if assignment else (1 - p)
            y0, y1 = potential[i]
            scores.append(ht_score(p, y0, y1, assignment))
        estimate = sum(scores, Q(0)) / n
        expected_estimator += probability * estimate
        assignment_mass += probability

    assert assignment_mass == 1
    assert expected_estimator == sate
    print("[PASS] exhaustive 2^4 assignment enumeration: E[HT estimate] equals finite-population SATE")


def check_uniform_range_width() -> None:
    # For p in [eta, 1-eta], width 1/(p(1-p)) <= 1/(eta(1-eta)).
    for eta in (Q(1, 10), Q(1, 5), Q(1, 3), Q(1, 2)):
        for p in (eta, (eta + (1 - eta)) / 2, 1 - eta):
            width = 1 / (p * (1 - p))
            uniform_bound = 1 / (eta * (1 - eta))
            assert width <= uniform_bound
    print("[PASS] propensity-bounded score range width is below 1/(eta(1-eta))")


def model_likelihood(model: int, data: tuple[tuple[int, int], ...]) -> Q:
    # Each unit has U ~ Bernoulli(1/2), then emits observed_pair(model, U).
    likelihood = Q(1)
    for observed in data:
        pair_probability = sum(
            (Q(1, 2) for u in (0, 1) if observed_pair(model, u) == observed),
            Q(0),
        )
        likelihood *= pair_probability
    return likelihood


def check_bayesian_posterior_invariance() -> None:
    # Compute likelihoods from the two SCMs for three observed units.
    data = ((0, 0), (1, 1), (1, 1))
    prior_one, prior_two = Q(2, 5), Q(3, 5)
    assert prior_one > 0 and prior_two > 0 and prior_one + prior_two == 1
    likelihood_one = model_likelihood(1, data)
    likelihood_two = model_likelihood(2, data)
    assert likelihood_one == likelihood_two == Q(1, 8)
    normalizer = prior_one * likelihood_one + prior_two * likelihood_two
    posterior_one = prior_one * likelihood_one / normalizer
    posterior_two = prior_two * likelihood_two / normalizer
    assert posterior_one == prior_one
    assert posterior_two == prior_two
    assert posterior_one / posterior_two == prior_one / prior_two
    print("[PASS] observationally equivalent SCMs leave posterior odds at prior odds")


def check_error_budget() -> None:
    budgets = (Q(1, 100), Q(2, 100), Q(2, 100))
    total = sum(budgets, Q(0))
    assert total == Q(1, 20)
    assert total <= Q(1, 10)
    print("[PASS] preallocated family-wise error budgets sum to at most alpha")


def main() -> None:
    check_nonidentifiability()
    check_confounding_fixture()
    check_unit_ht_identity()
    check_joint_design_unbiasedness()
    check_uniform_range_width()
    check_bayesian_posterior_invariance()
    check_error_budget()
    print("All Phase 04 Python exact-rational checks passed.")


if __name__ == "__main__":
    main()


# Extended finite checks: partial identification and predictable randomization.
def check_partial_identification_sensitivity_and_spending() -> None:
    observed = (Q(1, 2), Q(1, 2))
    small_class = [(observed, Q(1, 5)), (observed, Q(2, 5))]
    larger_class = small_class + [(observed, Q(4, 5))]
    small_effects = [effect for law, effect in small_class if law == observed]
    large_effects = [effect for law, effect in larger_class if law == observed]
    assert set(small_effects).issubset(set(large_effects))
    assert min(large_effects) <= min(small_effects)
    assert max(large_effects) >= max(small_effects)
    alpha = Q(1, 10)
    spent = sum((alpha / (n * (n + 1)) for n in range(1, 1001)), Q(0))
    assert spent <= alpha and spent > Q(99, 1000)
    print("[PASS] nested model classes widen identified sets and sequential alpha spending is bounded")


def check_predictable_adaptive_ht_unbiasedness() -> None:
    potential = ((Q(0), Q(1)), (Q(1, 4), Q(3, 4)), (Q(1), Q(1, 2)))

    def propensity(i: int, history: tuple[int, ...]) -> Q:
        if i == 0:
            return Q(1, 3)
        if i == 1:
            return Q(2, 3) if history[0] == 0 else Q(1, 3)
        return Q(1, 4) if history[-1] == 0 else Q(3, 4)

    expected, mass = Q(0), Q(0)
    n = len(potential)
    target = sum((y1 - y0 for y0, y1 in potential), Q(0)) / n
    for assignments in product((0, 1), repeat=n):
        probability, scores, history = Q(1), [], ()
        for i, assignment in enumerate(assignments):
            p = propensity(i, history)
            probability *= p if assignment else (1 - p)
            y0, y1 = potential[i]
            scores.append(ht_score(p, y0, y1, assignment))
            history += (assignment,)
        expected += probability * (sum(scores, Q(0)) / n)
        mass += probability
    assert mass == 1 and expected == target
    print("[PASS] exhaustive predictable-adaptive assignment enumeration preserves HT unbiasedness")


check_partial_identification_sensitivity_and_spending()
check_predictable_adaptive_ht_unbiasedness()


# Advanced exact finite fixtures: bounded-moment sets, contamination margins,
# and an adaptive superpopulation ATE design.
def check_bounded_moment_region_and_contamination() -> None:
    # The observable records are rational points in [0,1], not a finite
    # alphabet assumption. The test functions are bounded measurable moments.
    records = (Q(0), Q(1, 2), Q(1))
    features = (lambda z: z, lambda z: z * z)
    empirical = tuple(sum((f(z) for z in records), Q(0)) / len(records)
                      for f in features)
    assert empirical == (Q(1, 2), Q(5, 12))

    # A finite moment signature is used only as a pre-registered test family.
    candidate_moments = {
        "M0": (Q(1, 2), Q(5, 12)),
        "M1": (Q(2, 5), Q(1, 3)),
        "M2": (Q(1, 5), Q(1, 10)),
    }
    radius = Q(1, 10)
    confidence_set = {
        name for name, moments in candidate_moments.items()
        if max(abs(moments[j] - empirical[j]) for j in range(2)) <= radius
    }
    assert confidence_set == {"M0", "M1"}

    # Exact triangle-inequality accounting for observed contamination and
    # model approximation. These margins must be externally calibrated.
    target_moments = (Q(2, 5), Q(1, 4))
    observed_moments = (Q(1, 3), Q(1, 5))
    model_moments = (Q(3, 10), Q(1, 6))
    eps_obs = max(abs(a - b) for a, b in zip(observed_moments, target_moments))
    delta_model = max(abs(a - b) for a, b in zip(observed_moments, model_moments))
    total_margin = eps_obs + delta_model
    for j in range(2):
        assert abs(model_moments[j] - target_moments[j]) <= total_margin
    assert eps_obs == Q(1, 15)
    assert delta_model == Q(1, 30)
    print("[PASS] arbitrary-space bounded-moment fixture and calibrated contamination margins")


def check_adaptive_superpopulation_ate_unbiasedness() -> None:
    # Fresh IID unit types X in {0,1}, each with probability 1/2.
    # Both types have treatment effect 1/2, so the fixed population ATE is 1/2.
    potential_by_type = {
        0: (Q(0), Q(1, 2)),
        1: (Q(1, 2), Q(1)),
    }

    def propensity(i: int, x: int, history: tuple[int, ...]) -> Q:
        # Predictable after observing X_i and before drawing A_i.
        if i == 0:
            return Q(1, 3) if x == 0 else Q(2, 3)
        return Q(1, 3) if x == 0 and history[-1] == 0 else Q(2, 3)

    n = 2
    population_ate = Q(1, 2)
    expected_estimate = Q(0)
    total_mass = Q(0)
    for types in product((0, 1), repeat=n):
        type_probability = Q(1, 2) ** n
        for assignments in product((0, 1), repeat=n):
            probability = type_probability
            history: tuple[int, ...] = ()
            scores = []
            for i, (x, assignment) in enumerate(zip(types, assignments)):
                p = propensity(i, x, history)
                probability *= p if assignment else (1 - p)
                y0, y1 = potential_by_type[x]
                scores.append(ht_score(p, y0, y1, assignment))
                history += (assignment,)
            expected_estimate += probability * sum(scores, Q(0)) / n
            total_mass += probability
    assert total_mass == 1
    assert expected_estimate == population_ate
    print("[PASS] exact adaptive-context HT enumeration is unbiased for the fixed superpopulation ATE")


def check_superpopulation_heterogeneous_effect_range_counterexample() -> None:
    # X=0 has effect +1 and propensity 1/4; X=1 has effect -1
    # and propensity 3/4. The fresh-unit population ATE is exactly zero.
    eta = Q(1, 4)
    c_eta = 1 / (eta * (1 - eta))
    potential_by_type = {
        0: (Q(0), Q(1)),
        1: (Q(1), Q(0)),
    }
    propensities = {0: Q(1, 4), 1: Q(3, 4)}
    support = set()
    expected_score = Q(0)
    for x in (0, 1):
        y0, y1 = potential_by_type[x]
        p = propensities[x]
        for assignment in (0, 1):
            probability = Q(1, 2) * (p if assignment else 1 - p)
            score = ht_score(p, y0, y1, assignment)
            support.add(score)
            expected_score += probability * score

    assert support == {Q(-4), Q(0), Q(4)}
    assert max(support) - min(support) == 8
    assert c_eta == Q(16, 3)
    assert max(support) - min(support) > c_eta
    assert expected_score == Q(0)
    corrected_mgf_constant_squared = c_eta**2 + 4
    assert corrected_mgf_constant_squared == Q(292, 9)
    print("[PASS] heterogeneous-effect fixture falsifies the old direct-range step and checks corrected mgf constant")


check_bounded_moment_region_and_contamination()
check_adaptive_superpopulation_ate_unbiasedness()
check_superpopulation_heterogeneous_effect_range_counterexample()
