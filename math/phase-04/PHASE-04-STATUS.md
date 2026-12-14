# Phase 04 — Status and Acceptance

**Status: CONDITIONAL MATHEMATICAL PACKAGE COMPLETE.** The programme's confidence-controlled causal-lesson acceptance result is discharged under the explicitly declared causal-model, test-family, design, and calibration assumptions below. Unrestricted observational causal identification is not claimed.

## Required result

The roadmap requires a formal theory of causal attribution and evidence-based experience acceptance, including a confidence-controlled false-acceptance bound and an account of when causal attribution is impossible from observational experience alone.

The package now provides:
- SCM, intervention, observational/interventional, and potential-outcome semantics.
- An exact non-identifiability construction: two SCMs generate the same observational law but have different intervention effects. This also establishes that no estimator using only that observational law can be uniformly consistent over the unrestricted pair.
- Adjustment identification under consistency, exchangeability, and positivity.
- Fixed-design and predictable-randomization Horvitz–Thompson validation for the finite-population SATE.
- An anytime-valid predictable-randomization confidence sequence for a fixed superpopulation ATE under fresh IID units.
- Finite-alphabet method-of-types model confidence sets and outer intervals for partially identified effects.
- Bounded-moment confidence regions for arbitrary measurable observation spaces and arbitrary declared SCM classes, using a finite pre-registered test family.
- Calibrated contamination and approximate-model margins, with a separate estimand-approximation allowance.
- Error spending across repeated looks and pre-indexed lessons, and threshold-based accept/reject/abstain rules.

## Verification scope

The isolated Phase 04 Lean target contains the finite observational-equivalence construction, Horvitz–Thompson algebra, posterior-odds invariance, covered-set positive/negative decision soundness, moment-region closure under equal test signatures, and outer-interval inclusion conditional on true-model membership. It does **not** formalize Hoeffding, method-of-types, martingale concentration, alpha spending, calibration, or their sampling assumptions.

Python and SageMath independently check the finite rational examples, bounded-moment fixture, contamination margin arithmetic, alpha spending, and exhaustive predictable-adaptive assignment enumerations. These tests are finite fixtures, not proofs of coverage.

- **Phase 04 Lean/Python/Sage:** see the latest dedicated PR workflow linked in the final verification section below.
- **Legacy Phase 00–03 Lean:** remains a manual-opt-in regression; a skipped job is not a pass.
- **Independent review:** the original Phase 04 package passed its scoped independent review before this extension; the new results have CI verification but have not received external peer review.

## Assumptions that delimit the result

The bounded-moment theorem requires IID evaluation records, a true SCM inside the declared candidate class, and a finite family of measurable tests chosen before the evaluation data. The approximate-model theorem requires independently justified moment-contamination, moment-approximation, and estimand-approximation bounds. The randomized confidence sequences require known predictable propensities bounded away from zero and one, bounded outcomes, correct randomization conditional on the declared filtration, consistency, and no interference.

Accordingly, the package does not identify unrestricted latent causal structure from observational logs, validate an arbitrary graph, calibrate hidden-confounding sensitivity from data without further assumptions, handle unknown propensities or interference, or provide uniform inference over all measurable test functions. These are explicit impossibility/assumption boundaries, not unrecorded gaps.

**Novelty:** no novelty or priority claim. The confidence constructions are standard concentration/set-inclusion specializations; the non-identifiability result is an explicit RAIA counterexample.

**Acceptance:** conditional mathematical requirements complete; all assumptions and non-claims are recorded in EXTENDED-RESULTS.md, RESULT-REGISTER.md, LITERATURE-REVIEW.md, and the Phase 04–06 completion report.
