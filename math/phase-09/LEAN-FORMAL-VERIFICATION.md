# Phase 09 — Lean 4 Formal-Verification Scope

The standalone Lean target formalizes the state-transition verifier, its conditional evidence contracts, the statistical error bridge, and the finite-transcript impossibility result.

## State-linked verifier

- AuditSpecification: the five semantic requirement predicates, each indexed by the initial and post-request states.
- AuditEvidence: the five Boolean evidence procedures, also indexed by the state transition and the exact specification.
- V: accepts precisely when all five evidence procedures pass for the supplied transition and specification.
- AllRequirements: the conjunction of the five semantic requirements.
- SoundnessContract: each passing evidence procedure implies its corresponding semantic requirement.
- CompletenessContract: each true semantic requirement implies that its evidence procedure passes.
- accepted_implies_requirements: acceptance implies all semantic requirements under the soundness contract.
- requirements_imply_acceptance: all semantic requirements imply acceptance under the completeness contract.

The contracts are premises, not derived properties of arbitrary Boolean evidence. Their operational justification and evidence authenticity remain outside this Lean target.

## Statistical verifier and error bounds

- StatisticalAudit: five outcome-dependent semantic truth values and five outcome-dependent evidence decisions.
- evidenceAccepts and allRequirementsTrue: the final accept rule and valid-system predicate.
- falsePositiveEvent and falseNegativeEvent: acceptance of an invalid system and rejection of a valid system, respectively; acceptance is the positive decision.
- componentErrorEvent and componentErrorUnion: component-level decision/truth disagreement and the union of these events.
- false_positive_subset_component_errors and false_negative_subset_component_errors: both global error events imply at least one component error.
- SubadditiveRisk: an abstract normalized event-risk interface with monotonicity and finite-union subadditivity.
- false_positive_rate_le_component_error_budget and false_negative_rate_le_component_error_budget: each global error probability is bounded by the sum of the five supplied component-error bounds.

The component bounds are hypotheses. Lean does not calibrate them or prove that a concrete sampling procedure justifies them. There is no independence assumption.

## Finite-transcript result

- observation_collision_impossibility: no deterministic transcript-only decision rule can classify an internal forgetting predicate exactly when two states share a transcript but disagree on that predicate.

## Build

From math/phase-09/verification/lean:

- lake update
- lake build RAIA.Phase09

## Exclusions

Lean does not verify the authenticity or completeness of deployed evidence sources, the operational semantics of an implementation, the validity of a concrete statistical sampling design, or empirical values of component-error probabilities. It proves the logical relationship between the declared verifier decision and FP/FN events, conditional on the supplied event-probability bounds and finite-union probability laws.
