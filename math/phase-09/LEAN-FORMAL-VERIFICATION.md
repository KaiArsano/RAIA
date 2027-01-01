# Phase 09 — Lean 4 Formal-Verification Scope

The isolated Lean target formalizes the logical core of Phase 09.

## Formalized declarations
- Proposition-valued AuditEvidence and accepts: five proof-bearing evidence obligations and conjunctive acceptance.
- AuditFacts and AllRequirements: the five underlying system requirements.
- SoundnessContract: one explicit evidence-to-fact implication per obligation.
- CompletenessContract: one explicit fact-to-evidence implication per obligation.
- accepted_implies_requirements: acceptance implies all requirements under the soundness contract.
- requirements_imply_acceptance: all requirements imply acceptance under the completeness contract.
- SubadditiveRisk and eventUnion: an abstract probability/risk interface with empty-event and union-subadditivity laws.
- finite_union_error_bound: aggregate event risk is bounded by the sum of individual event risks.
- observation_collision_impossibility: no deterministic transcript-only decision rule can classify an internal forgetting predicate exactly when two states share a transcript but differ on that predicate.

## Build
From math/phase-09/verification/lean:
- lake update
- lake build RAIA.Phase09

## Exclusions
Lean does not verify the authenticity or completeness of real evidence sources, the operational semantics of a deployed verifier, a concrete statistical sampling design, or empirical values of false-positive/false-negative rates. The probability object is an interface satisfying the displayed laws; the union-bound result assumes each per-check event estimate has already been justified.
