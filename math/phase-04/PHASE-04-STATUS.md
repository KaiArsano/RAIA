# Phase 04 — Status and Acceptance

**Status: CONDITIONAL MATHEMATICAL PACKAGE COMPLETE.** The roadmap's causal-attribution and evidence-acceptance result is completed under explicit SCM-class, sampling, test-family, randomized-design, and calibration assumptions. This is not unrestricted observational identification.

## Required result

The phase now provides:
- SCM, intervention, observational/interventional, potential-outcome and estimand semantics.
- Adjustment identification under consistency, conditional exchangeability and positivity.
- An explicit pair of observationally equivalent SCMs with different interventional effects, establishing non-identifiability without additional assumptions or interventions.
- Finite-alphabet method-of-types model confidence sets and outer intervals for partially identified effects.
- Bounded-moment confidence regions on arbitrary measurable observation spaces for finite pre-registered tests.
- A countable-test extension with positive weights summing to one and a countable union-bound coverage guarantee.
- Calibrated contamination/model-approximation margins, with the estimand discrepancy separately charged.
- Anytime-valid design-based confidence sequences for the running finite-population SATE and the fixed superpopulation ATE under their distinct predictable-randomization assumptions.
- Repeated-look/lesson error spending and threshold-based accept/reject/abstain decisions.

## Verification scope

The isolated Phase 04 Lean target checks the finite SCM non-identifiability construction, HT algebra, posterior-odds invariance, covered-set decision logic, bounded-moment region closure under equality of test signatures, and outer-interval inclusion conditional on model coverage. It does **not** formalize Hoeffding, method-of-types, martingale concentration, countable union-bound coverage, alpha spending, calibration, or the sampling assumptions.

Python and SageMath fixtures check finite rational examples, finite bounded-moment sets, calibrated margin arithmetic, countable error-weight sums, and exhaustive predictable-adaptive assignment enumerations. These are finite fixtures, not general probability proofs.

**Verification snapshot:** Phase 04 Python and SageMath checks passed, and the dedicated `lake build RAIA.Phase04` job completed successfully on code snapshot `c6b20a07d95b2e405261a99201f08779e63115c8` (workflow run `49521966219`). Phase 04 Lean/Python/Sage source files were unchanged in subsequent code commits through the current PR head. The latest all-phase workflow records on the current head are gated with `action_required` and have no jobs, so they do not provide a new execution. This phase's unchanged source remains covered by the earlier successful build.

## Assumptions and boundaries

The finite/countable moment results require IID records, a true SCM within the declared class, bounded measurable tests fixed before validation, and a pre-registered countable weighting sequence where applicable. They are not uniform over an uncountable test class. Model-approximation and contamination radii must be independently calibrated. The randomized sequences require known predictable propensities bounded away from zero and one, bounded outcomes, conditional randomization, consistency and no interference; the superpopulation result also requires fresh IID units and pre-treatment contexts.

The package does not identify unrestricted latent causal structure from observational logs, validate an arbitrary causal graph, infer hidden-confounding sensitivity bounds from data alone, handle unknown propensities/interference without a separate theorem, or provide a VC/pseudodimension confidence radius. These are explicit boundaries.

**Novelty:** no novelty or priority claim. The confidence constructions are standard concentration and set-inclusion specializations; the SCM pair is an explicit counterexample to unrestricted observational identification.

**Acceptance:** the Phase 04 required mathematical result is complete under the assumptions above. The broader provenance-aware problem of uncertain graphs, adaptive/reused evidence and dependent experience traces remains outside this conditional package.
