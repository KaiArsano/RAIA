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

The Lean verification uses two isolated modules. `RAIA.Phase04` checks the finite SCM non-identifiability construction, HT algebra, posterior-odds invariance, covered-set decision logic, bounded-moment region closure under equality of test signatures, and outer-interval inclusion conditional on model coverage. `RAIA.Phase04Superpopulation` additionally proves bounded-centred and conditional-kernel Hoeffding MGF lemmas, the residual/unit-effect MGF decomposition, a generic finite-look sub-Gaussian martingale tail bound, the derived mean radius, a countable union bound, and the exact telescoping alpha-spending schedule. Those concentration results are conditional on the filtration/adaptedness/MGF premises in their Lean types. The end-to-end construction of all these premises from the complete fresh-IID/context-adaptive randomized causal design is not yet a single Lean theorem. Method-of-types coverage, adjustment identification, calibration, and the substantive sampling assumptions remain paper-level.

Python and SageMath fixtures check finite rational examples, finite bounded-moment sets, calibrated margin arithmetic, countable error-weight sums, exhaustive predictable-adaptive assignment enumerations, and the heterogeneous-effects range counterexample (support width 8 versus c_eta=16/3 at eta=1/4). These are finite fixtures, not general probability proofs.

**Historical verification snapshot:** source `fb0f735035b731c64c2efbaa03540b3157ebe202` passed run [49996104621](https://github.com/KaiArsano/RAIA/actions/runs/49996104621). That run predates the superpopulation ATE proof correction below and is not the verification evidence for the corrected theorem. The superseding current-source verification is recorded at the end of this file.

## Assumptions and boundaries

The finite/countable moment results require IID records, a true SCM within the declared class, bounded measurable tests fixed before validation, and a pre-registered countable weighting sequence where applicable. They are not uniform over an uncountable test class. Model-approximation and contamination radii must be independently calibrated. The randomized sequences require known predictable propensities bounded away from zero and one, bounded outcomes, conditional randomization, consistency and no interference; the superpopulation result also requires fresh IID units and pre-treatment contexts.

The package does not identify unrestricted latent causal structure from observational logs, validate an arbitrary causal graph, infer hidden-confounding sensitivity bounds from data alone, handle unknown propensities/interference without a separate theorem, or provide a VC/pseudodimension confidence radius. These are explicit boundaries.

**Novelty:** no novelty or priority claim. The confidence constructions are standard concentration and set-inclusion specializations; the SCM pair is an explicit counterexample to unrestricted observational identification.

**Acceptance:** the Phase 04 required mathematical result is complete under the assumptions above. The broader provenance-aware problem of uncertain graphs, adaptive/reused evidence and dependent experience traces remains outside this conditional package.


## Independent audit addendum — 17 December 2026

This addendum records the earlier audit snapshot and its successful checks. Its head references are historical, and its superpopulation-ATE proof is superseded by the corrected conditional-mgf decomposition and current-source verification recorded below. The broad joint theorem over graph adequacy, adaptive/dependent provenance, and unrestricted observational inference remains open.


## Final correction verification — 17 December 2026

The corrected mathematical and Paper B TeX source snapshot is
5d4c483c51d9f39fd8256e5bcd15cd29fca9a081. Dedicated Phase 04 workflow
[50009650028](https://github.com/KaiArsano/RAIA/actions/runs/50009650028)
completed successfully on that snapshot:

- Python exact-rational checks, job 154155762702: **passed**.
- SageMath exact-rational checks, job 154155762958: **passed**.
- Isolated Lean 4 Phase 04 build, job 154155762415: **passed**, including
  the explicit lake build RAIA.Phase04 step.

Paper B compilation, PDF validation, and commit passed in
[run 50009650019](https://github.com/KaiArsano/RAIA/actions/runs/50009650019),
job 154155740689. The generated-PDF commit
b59ff862b300919aad479ac66c986bfdb1481f24 was the PR #11 tip at that earlier verification point; it was
the PDF-only child of the tested source snapshot above. The Phase 04
mathematical source, TeX inputs, Lean module, and Python/SageMath checks
therefore match the tested source snapshot.

The aggregate math workflow skipped the legacy Phase 00–03 Lean regression
(job 154155745014 in run
[50009650196](https://github.com/KaiArsano/RAIA/actions/runs/50009650196));
it is not counted as a pass. Phase 04's isolated Lean target is the only Lean
target included in this Phase 04 verdict.

**Current independent verdict: CONDITIONAL PASS** for the Phase 04 required
mathematical result under the declared SCM-class, IID sampling, pre-registered
finite/countable test-family, calibration, and randomized-design assumptions.
The superpopulation ATE concentration theorem is a corrected paper proof;
the current Lean module does not formalise its Hoeffding/martingale
concentration argument. The open issues listed above remain open.


## Lean concentration supplement and current-source verification — 17 December 2026

The separate Lean supplement now contains a machine-checked generic concentration chain for the corrected superpopulation HT decomposition. In particular, it proves the proxy addition `1 + (c_eta/2)^2 = (c_eta^2+4)/4`, the two-sided finite-look bound, the empirical-mean radius obtained by inversion, countable error spending, and the exact allocation `alpha/((n+1)(n+2))` for look `n+1`. The hypotheses remain explicit rather than being hidden or weakened.

Dedicated run [50086638733](https://github.com/KaiArsano/RAIA/actions/runs/50086638733) passed on code commit `bd42a498a0d34f795538ef4c0b9d054039c707db`: Python job `154421400854`, SageMath job `154421401539`, and Lean job `154421401728` all succeeded. Lean explicitly built both `RAIA.Phase04` and `RAIA.Phase04Superpopulation`. The legacy Phase 00–03 Lean regression was not run and is not counted as a pass.

Paper B compilation/PDF validation/commit succeeded in [run 50086638940](https://github.com/KaiArsano/RAIA/actions/runs/50086638940). PR #11 remains open and unmerged; the current tip after the tested source commit contains only the generated Paper B PDF. The independent verdict remains **CONDITIONAL PASS**, not unrestricted causal identification or a full Lean proof of every sampling-model bridge.
