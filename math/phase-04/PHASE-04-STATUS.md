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
- Anytime-valid design-based confidence sequences for the running finite-population SATE and the fixed superpopulation ATE under their distinct predictable-randomization assumptions. The superpopulation proof uses a corrected conditional-mgf decomposition and radius constant sqrt(c_eta^2+4); it does not apply c_eta directly to the population-centered score.
- Repeated-look/lesson error spending and threshold-based accept/reject/abstain decisions.

## Verification scope

The isolated Phase 04 Lean target checks the finite SCM non-identifiability construction, HT algebra, posterior-odds invariance, covered-set decision logic, bounded-moment region closure under equality of test signatures, and outer-interval inclusion conditional on model coverage. It does **not** formalize Hoeffding, method-of-types, martingale concentration, countable union-bound coverage, alpha spending, calibration, or the sampling assumptions.

Python and SageMath fixtures check finite rational examples, finite bounded-moment sets, calibrated margin arithmetic, countable error-weight sums, exhaustive predictable-adaptive assignment enumerations, and the heterogeneous-effects range counterexample (support width 8 versus c_eta=16/3 at eta=1/4). These are finite fixtures, not general probability proofs.

**Final verification:** The corrected Phase 04 source head `fb0f735035b731c64c2efbaa03540b3157ebe202` passed dedicated workflow [49996104621](https://github.com/KaiArsano/RAIA/actions/runs/49996104621): Python job `154111043073`, SageMath job `154111042964`, and isolated Lean 4 job `154111042603` all succeeded, including the explicit `Build Phase 04 Lean module explicitly` step. Paper B was rebuilt and its generated PDF verified/committed by [run 49996104652](https://github.com/KaiArsano/RAIA/actions/runs/49996104652). Final PR head `19d517b20be15e88ce5e9b62d2ddabe7588398fa` differs from the tested mathematical/TeX source head only by the generated PDF and Phase 04 verification/status documentation.

## Assumptions and boundaries

The finite/countable moment results require IID records, a true SCM within the declared class, bounded measurable tests fixed before validation, and a pre-registered countable weighting sequence where applicable. They are not uniform over an uncountable test class. Model-approximation and contamination radii must be independently calibrated. The randomized sequences require known predictable propensities bounded away from zero and one, bounded outcomes, conditional randomization, consistency and no interference; the superpopulation result also requires fresh IID units and pre-treatment contexts.

The package does not identify unrestricted latent causal structure from observational logs, validate an arbitrary causal graph, infer hidden-confounding sensitivity bounds from data alone, handle unknown propensities/interference without a separate theorem, or provide a VC/pseudodimension confidence radius. These are explicit boundaries.

**Novelty:** no novelty or priority claim. The confidence constructions are standard concentration and set-inclusion specializations; the SCM pair is an explicit counterexample to unrestricted observational identification.

**Acceptance:** the Phase 04 required mathematical result is complete under the assumptions above. The broader provenance-aware problem of uncertain graphs, adaptive/reused evidence and dependent experience traces remains outside this conditional package.


## Independent audit addendum — 17 December 2026

The expanded package received an independent mathematical audit and exact-rational spot checks. The corrected Phase 04 mathematical/TeX source head `fb0f735035b731c64c2efbaa03540b3157ebe202` passed the dedicated Python, SageMath, and Lean jobs in workflow [49996104621](https://github.com/KaiArsano/RAIA/actions/runs/49996104621), and Paper B compiled and its PDF was verified/committed in [run 49996104652](https://github.com/KaiArsano/RAIA/actions/runs/49996104652). The current branch head `8330c1707a0d162a82146dd0c54b17c1efb302bc` differs from the tested source head only by the PDF artifact. The broad joint theorem over graph adequacy, adaptive/dependent provenance, and unrestricted observational inference remains open; the conditional package-complete label applies only to the deliverables and assumptions itemized above.
