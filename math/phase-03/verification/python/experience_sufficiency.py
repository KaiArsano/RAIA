"""Exact finite checks for RAIA Phase 03.

Checks predictive quotient construction/refinement, provenance sidecars,
versioned persistence round-tripping, a reward-only counterexample, and
TV inequalities using exact fractions. This is a mathematical fixture,
not a RAIA implementation or benchmark.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import combinations, product


HISTORIES = {
    "h0": {"qA": (Q(1, 2), Q(1, 2)), "qB": (Q(1), Q(0))},
    "h1": {"qA": (Q(1, 2), Q(1, 2)), "qB": (Q(1), Q(0))},
    "h2": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h3": {"qA": (Q(1), Q(0)), "qB": (Q(0), Q(1))},
    "h4": {"qA": (Q(0), Q(1)), "qB": (Q(1, 2), Q(1, 2))},
    "h5": {"qA": (Q(0), Q(1)), "qB": (Q(1, 2), Q(1, 2))},
}
LINEAGE = {
    "h0": frozenset({"src-a", "src-b"}),
    "h1": frozenset({"src-a", "src-b"}),
    "h2": frozenset({"src-c"}),
    "h3": frozenset({"src-c", "src-d"}),
    "h4": frozenset({"src-e"}),
    "h5": frozenset({"src-e"}),
}


@dataclass(frozen=True)
class ExperienceSnapshot:
    episode_id: str
    record_id: str
    parent_id: str | None
    episode_payload: tuple[str, ...]
    registered_lineage: tuple[str, ...]
    environment_version: str
    model_version: str
    query_class_version: str
    representation_version: str
    provenance_version: str
    evidence_status: str
    transformation_id: str


def signature(history: str) -> tuple[tuple[Q, ...], ...]:
    return tuple(HISTORIES[history][q] for q in sorted(HISTORIES[history]))


def is_probability_distribution(values: tuple[Q, ...]) -> bool:
    return all(value >= 0 for value in values) and sum(values) == 1


def tv(p: tuple[Q, ...], q: tuple[Q, ...]) -> Q:
    """TV for finite distributions: one half of the L1 distance."""
    assert len(p) == len(q)
    assert is_probability_distribution(p)
    assert is_probability_distribution(q)
    return sum(abs(x - y) for x, y in zip(p, q)) / 2


def expectation(p: tuple[Q, ...], utility: tuple[Q, ...]) -> Q:
    assert len(p) == len(utility)
    return sum(x * u for x, u in zip(p, utility))


def finite_bayes_update(
    prior: tuple[Q, ...],
    transition: tuple[tuple[Q, ...], ...],
    observed_pair_likelihood: tuple[tuple[Q, ...], ...],
) -> tuple[Q, ...]:
    """Exact finite Bayesian update for a joint observation/outcome event."""
    n = len(prior)
    assert n > 0 and len(transition) == n
    assert len(observed_pair_likelihood) == n
    assert all(len(row) == n for row in transition)
    assert all(len(row) == n for row in observed_pair_likelihood)
    assert all(value >= 0 for value in prior)
    assert sum(prior) == 1
    assert all(all(value >= 0 for value in row) and sum(row) == 1
               for row in transition)
    assert all(value >= 0 for row in observed_pair_likelihood for value in row)

    numerators = tuple(
        sum(
            prior[s] * transition[s][next_state]
            * observed_pair_likelihood[s][next_state]
            for s in range(n)
        )
        for next_state in range(n)
    )
    evidence = sum(numerators)
    if evidence <= 0:
        raise ValueError("The observed observation/outcome pair has zero probability.")
    posterior = tuple(value / evidence for value in numerators)
    assert all(value >= 0 for value in posterior)
    assert sum(posterior) == 1
    return posterior


def verify_pomdp_outcome_updates_belief() -> None:
    # Two states, a single uninformative observation, and identity state
    # transitions. The recorded outcome y=0 occurs only in next state 0,
    # so conditioning on y=0 must change the 50/50 prior to (1,0).
    prior = (Q(1, 2), Q(1, 2))
    identity_transition = (
        (Q(1), Q(0)),
        (Q(0), Q(1)),
    )
    outcome_zero = (
        (Q(1), Q(0)),
        (Q(1), Q(0)),
    )
    outcome_one = (
        (Q(0), Q(1)),
        (Q(0), Q(1)),
    )
    # For each previous/next state pair, the two outcome likelihoods sum to 1.
    for s in range(2):
        for next_state in range(2):
            assert outcome_zero[s][next_state] + outcome_one[s][next_state] == 1

    posterior_with_outcome = finite_bayes_update(
        prior, identity_transition, outcome_zero
    )
    # Marginalising over the outcome gives likelihood 1 for observation alone;
    # an observation-only update therefore leaves the prior unchanged.
    observation_only_likelihood = tuple(
        tuple(outcome_zero[s][n] + outcome_one[s][n] for n in range(2))
        for s in range(2)
    )
    posterior_without_outcome = finite_bayes_update(
        prior, identity_transition, observation_only_likelihood
    )
    assert posterior_with_outcome == (Q(1), Q(0))
    assert posterior_without_outcome == prior


def compositions(total: int, n: int):
    if n == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in compositions(total - first, n - 1):
            yield (first,) + rest


def is_exact_encoding(code: dict[str, object]) -> bool:
    histories = tuple(HISTORIES)
    return all(
        code[h] != code[h2] or signature(h) == signature(h2)
        for h, h2 in product(histories, repeat=2)
    )


def verify_quotient_and_lineage() -> tuple[int, int]:
    histories = tuple(HISTORIES)
    signatures = {h: signature(h) for h in histories}
    for query_laws in signatures.values():
        assert all(is_probability_distribution(law) for law in query_laws)

    classes: dict[tuple, set[str]] = {}
    for history, sig in signatures.items():
        classes.setdefault(sig, set()).add(history)
    assert len(classes) == 3
    assert sorted(len(group) for group in classes.values()) == [2, 2, 2]

    class_number = {sig: index for index, sig in enumerate(classes)}
    quotient_code = {h: class_number[signatures[h]] for h in histories}
    for h, h2 in product(histories, repeat=2):
        assert (quotient_code[h] == quotient_code[h2]) == (
            signatures[h] == signatures[h2]
        )
    assert is_exact_encoding(quotient_code)

    # An exact refinement may split an equivalence class, but cannot merge
    # histories whose future-query laws differ.
    refinement = {h: (quotient_code[h], h) for h in histories}
    assert is_exact_encoding(refinement)

    # This deliberately lossy code merges two distinguishable histories.
    bad_code = {h: index for index, h in enumerate(histories)}
    bad_code["h2"] = bad_code["h0"]
    assert not is_exact_encoding(bad_code)

    sidecar = {h: (quotient_code[h], LINEAGE[h]) for h in histories}
    sidecar_classes = set(sidecar.values())
    assert len(sidecar_classes) == 4
    for h, h2 in product(histories, repeat=2):
        if sidecar[h] == sidecar[h2]:
            assert signatures[h] == signatures[h2]
            assert LINEAGE[h] == LINEAGE[h2]
    # Equal predictive laws with distinct registered lineage must remain
    # distinct in the paired predictive/lineage representation.
    assert signatures["h2"] == signatures["h3"]
    assert LINEAGE["h2"] != LINEAGE["h3"]
    assert sidecar["h2"] != sidecar["h3"]
    return len(classes), len(sidecar_classes)


def verify_persistence_round_trip() -> None:
    record = ExperienceSnapshot(
        episode_id="episode-17",
        record_id="record-17-v2",
        parent_id="record-17-v1",
        episode_payload=("s0", "a0", "o1", "y1", "s1"),
        registered_lineage=("src-a", "src-c"),
        environment_version="env-v2",
        model_version="model-v4",
        query_class_version="queries-v3",
        representation_version="repr-v2",
        provenance_version="lineage-v1",
        evidence_status="unvalidated",
        transformation_id="capture-001",
    )
    # Abstract in-memory fixture only: tuple construction/reconstruction
    # preserves every declared field. This is not a byte codec, storage-engine,
    # corruption, or schema-migration test.
    encoded = tuple(record.__dict__.values())
    restored = ExperienceSnapshot(*encoded)
    assert restored == record


def verify_tv_bound_and_triangle() -> tuple[int, int]:
    checked = 0
    distributions = [
        tuple(Q(x, 4) for x in xs) for xs in compositions(4, 3)
    ]
    utilities = list(product((Q(0), Q(1, 2), Q(1)), repeat=3))
    for p, q in combinations(distributions, 2):
        distance = tv(p, q)
        for utility in utilities:
            gap = abs(expectation(p, utility) - expectation(q, utility))
            assert gap <= distance, (p, q, utility, gap, distance)
            checked += 1

    p = (Q(1, 2), Q(1, 3), Q(1, 6))
    q = (Q(1, 6), Q(1, 3), Q(1, 2))
    utility = (Q(-2), Q(1), Q(4))
    gap = abs(expectation(p, utility) - expectation(q, utility))
    assert gap <= (Q(4) - Q(-2)) * tv(p, q)
    checked += 1

    triangle_checks = 0
    for p, q, r in product(distributions, repeat=3):
        assert tv(p, r) <= tv(p, q) + tv(q, r)
        triangle_checks += 1
    return checked, triangle_checks


def verify() -> None:
    quotient_count, sidecar_count = verify_quotient_and_lineage()
    verify_persistence_round_trip()
    verify_pomdp_outcome_updates_belief()

    # Equal immediate expected reward does not preserve future outcome laws.
    immediate_reward = {"left": Q(0), "right": Q(0)}
    future_law = {
        "left": (Q(1), Q(0)),
        "right": (Q(0), Q(1)),
    }
    assert immediate_reward["left"] == immediate_reward["right"]
    assert future_law["left"] != future_law["right"]

    tv_checks, triangle_checks = verify_tv_bound_and_triangle()
    print("Phase 03 Python exact finite checks: PASS")
    print(f"histories: {len(HISTORIES)}")
    print(f"predictive quotient classes: {quotient_count}")
    print(f"predictive + lineage classes: {sidecar_count}")
    print(f"TV/utility inequalities checked: {tv_checks}")
    print(f"TV triangle cases checked: {triangle_checks}")
    print("POMDP outcome-sensitive Bayesian update: PASS")
    print("persistence round-trip, exact encoding, refinement, and counterexamples: PASS")


if __name__ == "__main__":
    verify()
