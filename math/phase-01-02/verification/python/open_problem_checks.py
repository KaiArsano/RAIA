#!/usr/bin/env python3
"""Finite exact checks for the Phase 01–02 open-problem resolutions.

All arithmetic is rational and all state spaces are finite. These tests verify
examples and inequalities on declared fixtures; they do not validate a live
RAIA architecture or provenance capture service.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import combinations, product
from typing import FrozenSet, Iterable, Sequence


def tv(left: Sequence[Q], right: Sequence[Q]) -> Q:
    """Total variation distance for distributions on a finite common space."""
    assert len(left) == len(right)
    return sum((abs(a - b) for a, b in zip(left, right)), Q(0)) / 2


def apply_kernel(distribution: Sequence[Q], kernel: Sequence[Sequence[Q]]) -> tuple[Q, ...]:
    """Apply a row-stochastic matrix to a row distribution."""
    assert len(distribution) == len(kernel)
    width = len(kernel[0])
    assert all(len(row) == width for row in kernel)
    return tuple(
        sum((distribution[i] * kernel[i][j] for i in range(len(kernel))), Q(0))
        for j in range(width)
    )


def dobrushin_coefficient(kernel: Sequence[Sequence[Q]]) -> Q:
    """Finite-state Dobrushin coefficient: maximum TV distance between rows."""
    return max(
        (tv(kernel[i], kernel[j]) for i, j in combinations(range(len(kernel)), 2)),
        default=Q(0),
    )


def kernel_perturbation(kernel: Sequence[Sequence[Q]],
                        alternate: Sequence[Sequence[Q]]) -> Q:
    """Uniform row-wise TV perturbation between two kernels."""
    return max(tv(row, other) for row, other in zip(kernel, alternate))


def check_stochastic_perturbation_bound() -> int:
    points = (Q(0), Q(1, 2), Q(1))
    distributions = [(p, 1 - p) for p in points]
    kernels = [(row0, row1) for row0 in distributions for row1 in distributions]
    checks = 0

    # Exhaust every two-state distribution and every pair of two-state kernels
    # whose entries lie on the exact {0, 1/2, 1} rational grid.
    for mu, nu, kernel, alternate in product(
        distributions, distributions, kernels, kernels
    ):
        contraction = dobrushin_coefficient(kernel)
        perturbation = kernel_perturbation(kernel, alternate)
        left = tv(apply_kernel(mu, kernel), apply_kernel(nu, alternate))
        right = contraction * tv(mu, nu) + perturbation
        assert left <= right
        checks += 1

    # For any [0, 1]-valued utility on the two-state output space,
    # expectation differences are bounded by total variation.
    utilities = list(product(points, repeat=2))
    for mu, nu, utility in product(distributions, distributions, utilities):
        expected_mu = sum((p * u for p, u in zip(mu, utility)), Q(0))
        expected_nu = sum((p * u for p, u in zip(nu, utility)), Q(0))
        assert abs(expected_mu - expected_nu) <= tv(mu, nu)
        checks += 1

    return checks


def closure(sources: Iterable[str], relation: set[tuple[str, str]]) -> FrozenSet[str]:
    """Reflexive-transitive forward closure of a binary dependency relation."""
    result = set(sources)
    while True:
        additions = {target for source, target in relation if source in result}
        updated = result | additions
        if updated == result:
            return frozenset(result)
        result = updated


def forward_closed(candidate: set[str], relation: set[tuple[str, str]]) -> bool:
    return all(target in candidate for source, target in relation if source in candidate)


def powerset(items: Sequence[str]) -> list[set[str]]:
    return [
        set(choice)
        for size in range(len(items) + 1)
        for choice in combinations(items, size)
    ]


def cost(items: Iterable[str], node_cost: dict[str, Q]) -> Q:
    return sum((node_cost[item] for item in items), Q(0))


def check_uncertainty_envelope_and_minimum_cost() -> tuple[int, int]:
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
    upper_relation = certain | uncertain
    actual_relations = [
        certain | set(choice)
        for choice in powerset(tuple(uncertain))
    ]
    source_sets = powerset(universe)
    node_cost = {
        "data": Q(5),
        "feature": Q(2),
        "model": Q(7),
        "index": Q(3),
        "deployment": Q(4),
    }
    envelope_checks = 0
    optimality_checks = 0

    for sources in source_sets:
        lower = closure(sources, certain)
        upper = closure(sources, upper_relation)
        assert lower <= upper
        for actual in actual_relations:
            middle = closure(sources, actual)
            assert lower <= middle <= upper
            envelope_checks += 1

        # The upper closure is the least forward-closed superset of sources
        # under every dependency that may be actual. Therefore it minimizes
        # every nonnegative additive node-review cost.
        assert forward_closed(set(upper), upper_relation)
        for candidate in source_sets:
            if sources <= candidate and forward_closed(candidate, upper_relation):
                assert upper <= candidate
                assert cost(upper, node_cost) <= cost(candidate, node_cost)
                optimality_checks += 1

    return envelope_checks, optimality_checks


def backward_slice(outputs: Iterable[str],
                   dependencies: set[tuple[str, str]]) -> FrozenSet[str]:
    """All declared mutable ancestors of output sinks within the graph horizon."""
    included = set(outputs)
    while True:
        additions = {
            source for source, target in dependencies if target in included
        }
        updated = included | additions
        if updated == included:
            return frozenset(included)
        included = updated


def check_state_boundary_and_task_contexts() -> None:
    # State is defined by the backward causal slice of protected output sinks,
    # not by a universal hard-coded list of module names.
    influence_edges = {
        ("memory", "retrieval"),
        ("retrieval", "shared_encoder"),
        ("normalization_state", "shared_encoder"),
        ("shared_encoder", "router"),
        ("router", "output"),
        ("cache", "output"),
        ("parameters", "output"),
        ("optimizer_state", "next_parameters"),
        ("random_state", "next_parameters"),
        ("next_parameters", "output"),
    }
    observed = backward_slice({"output", "next_parameters"}, influence_edges)
    expected = {
        "output", "next_parameters", "memory", "retrieval",
        "normalization_state", "shared_encoder", "router", "cache",
        "parameters", "optimizer_state", "random_state",
    }
    assert observed == expected

    # The same raw input can belong to two task contexts with different
    # requirements; contexts are pairs, not a disjoint partition of X.
    contexts = {("translation", "same-input"), ("summarization", "same-input")}
    required = {
        ("translation", "same-input"): {"core", "translation_module"},
        ("summarization", "same-input"): {"core", "summary_module"},
    }
    assert len(contexts) == 2
    assert required[("translation", "same-input")] != required[
        ("summarization", "same-input")
    ]


@dataclass(frozen=True)
class TrainingStepTrace:
    step_id: str
    batch: FrozenSet[str]
    model_before: str
    optimizer_before: str
    scheduler_before: str
    random_stream_before: str
    code_digest: str
    config_digest: str
    environment_digest: str
    model_after: str
    optimizer_after: str
    scheduler_after: str
    random_stream_after: str
    observed_inputs: FrozenSet[str]
    observed_outputs: FrozenSet[str]
    opaque_external_dependency: bool = False

    @property
    def required_inputs(self) -> FrozenSet[str]:
        return self.batch | frozenset({
            self.model_before,
            self.optimizer_before,
            self.scheduler_before,
            self.random_stream_before,
            self.code_digest,
            self.config_digest,
            self.environment_digest,
        })

    @property
    def required_outputs(self) -> FrozenSet[str]:
        return frozenset({
            self.model_after,
            self.optimizer_after,
            self.scheduler_after,
            self.random_stream_after,
        })

    @property
    def capture_complete_for_declared_step(self) -> bool:
        return (
            self.required_inputs <= self.observed_inputs
            and self.required_outputs <= self.observed_outputs
            and not self.opaque_external_dependency
        )


def check_training_trace_contract() -> None:
    batch = frozenset({"record-1", "record-2", "record-3"})
    inputs = batch | frozenset({
        "model-v1", "optimizer-v1", "scheduler-v1", "rng-v1",
        "code-hash", "config-hash", "environment-hash",
    })
    outputs = frozenset({
        "model-v2", "optimizer-v2", "scheduler-v2", "rng-v2",
    })
    complete = TrainingStepTrace(
        "step-17", batch, "model-v1", "optimizer-v1", "scheduler-v1",
        "rng-v1", "code-hash", "config-hash", "environment-hash",
        "model-v2", "optimizer-v2", "scheduler-v2", "rng-v2",
        inputs, outputs,
    )
    assert complete.capture_complete_for_declared_step
    assert batch <= complete.required_inputs

    missing_rng = TrainingStepTrace(
        "step-18", batch, "model-v1", "optimizer-v1", "scheduler-v1",
        "rng-v1", "code-hash", "config-hash", "environment-hash",
        "model-v2", "optimizer-v2", "scheduler-v2", "rng-v2",
        inputs - {"rng-v1"}, outputs,
    )
    assert not missing_rng.capture_complete_for_declared_step

    opaque = TrainingStepTrace(
        "step-19", batch, "model-v1", "optimizer-v1", "scheduler-v1",
        "rng-v1", "code-hash", "config-hash", "environment-hash",
        "model-v2", "optimizer-v2", "scheduler-v2", "rng-v2",
        inputs, outputs, opaque_external_dependency=True,
    )
    assert not opaque.capture_complete_for_declared_step


def check_typed_propagation_policy() -> None:
    # Usage and attribution are recorded but do not automatically mean
    # potential information derivation. Copies and deployments have separate
    # propagation semantics for a revocation inspection.
    propagates_influence = {
        "DERIVED_FROM": True,
        "USED_BY": False,
        "ASSOCIATED_WITH": False,
        "ATTRIBUTED_TO": False,
    }
    propagates_location = {
        "COPIED_AS": True,
        "DEPLOYED_AS": True,
        "USED_BY": False,
        "ASSOCIATED_WITH": False,
    }
    assert propagates_influence["DERIVED_FROM"]
    assert not propagates_influence["USED_BY"]
    assert not propagates_influence["ASSOCIATED_WITH"]
    assert propagates_location["COPIED_AS"] and propagates_location["DEPLOYED_AS"]


def check_dag_behavior_error_bound() -> None:
    # Baseline and revised source artifact values.
    old = {"data-a": Q(1), "data-b": Q(2)}
    new = {"data-a": Q(3, 2), "data-b": Q(3, 2)}

    # Two-input feature transformation and a downstream model artifact.
    old_feature = old["data-a"] + 2 * old["data-b"]
    new_feature = new["data-a"] + 2 * new["data-b"] + Q(1, 100)
    old_model = 3 * old_feature + old["data-b"]
    new_model = 3 * new_feature + new["data-b"] + Q(1, 200)

    actual = {
        "data-a": abs(new["data-a"] - old["data-a"]),
        "data-b": abs(new["data-b"] - old["data-b"]),
        "feature": abs(new_feature - old_feature),
        "model": abs(new_model - old_model),
    }

    # Local reprocessing residuals and coordinate-wise Lipschitz constants.
    bound = {
        "data-a": actual["data-a"],
        "data-b": actual["data-b"],
        "feature": Q(1, 100) + 1 * actual["data-a"] + 2 * actual["data-b"],
        "model": Q(1, 200) + 3 * (
            Q(1, 100) + actual["data-a"] + 2 * actual["data-b"]
        ) + actual["data-b"],
    }
    assert actual["feature"] <= bound["feature"]
    assert actual["model"] <= bound["model"]



def check_feedforward_intervention_sensitivity() -> int:
    """Catch omission of the changed layer's activation Lipschitz factor."""
    checks = 0

    # Final-layer intervention: sigma_1(z)=2z, W=1, W'=0, h_0=1.
    # The downstream product is empty and must equal one.
    activation_lip = Q(2)
    weight, changed_weight, feature = Q(1), Q(0), Q(1)
    actual = abs(activation_lip * weight * feature
                 - activation_lip * changed_weight * feature)
    old_bound_without_s_i = abs(weight - changed_weight) * abs(feature)
    corrected_final_bound = (
        activation_lip * abs(weight - changed_weight) * abs(feature)
    )
    assert actual == Q(2)
    assert old_bound_without_s_i == Q(1)
    assert actual > old_bound_without_s_i  # regression: old statement is false
    assert actual <= corrected_final_bound
    checks += 1

    # Non-final intervention: changed layer has s_i=3. The next layer has
    # s_2=1/2 and W_2=2, so its downstream multiplier is exactly one.
    s_i = Q(3)
    downstream = Q(1, 2) * Q(2)
    actual_nonfinal = abs(s_i * (Q(1) - Q(0)) * Q(1) * downstream)
    old_nonfinal = abs(Q(1) - Q(0)) * Q(1) * downstream
    corrected_nonfinal = s_i * downstream * abs(Q(1) - Q(0)) * Q(1)
    assert actual_nonfinal == Q(3)
    assert actual_nonfinal > old_nonfinal
    assert actual_nonfinal <= corrected_nonfinal
    checks += 1

    return checks


def verify() -> None:
    sensitivity_checks = check_feedforward_intervention_sensitivity()\n    stochastic_checks = check_stochastic_perturbation_bound()
    envelope_checks, optimality_checks = check_uncertainty_envelope_and_minimum_cost()
    check_state_boundary_and_task_contexts()
    check_training_trace_contract()
    check_typed_propagation_policy()
    check_dag_behavior_error_bound()

    print("Phase 01–02 open-problem finite checks: PASS")
    print(f"feed-forward activation sensitivity regression cases: {sensitivity_checks}")\n    print(f"stochastic kernel/utility inequalities checked: {stochastic_checks}")
    print(f"actual relation closure envelopes checked: {envelope_checks}")
    print(f"weighted conservative-closure minimality checks: {optimality_checks}")
    print("state boundary, overlapping contexts, training trace, typed edges, DAG sensitivity: PASS")


if __name__ == "__main__":
    verify()
