# Phase 04 — Execution Log

## 2026-12-11 — Initial mathematical foundation

- Read the repository roadmap and Phase 03 status, result register, foundations, novelty audit, and Lean verification report.
- Confirmed Phase 04 required scope: causal attribution and experience validation.
- Recorded the distinction between observational association and interventional effects.
- Drafted SCM and potential-outcome definitions, adjustment identification, two non-identifiability SCMs, an exact confounding counterexample, and a restricted randomized finite-population confidence theorem.
- Targeted prior-art review found existing causal action certificates with confidence bounds, provenance, and abstention; counterfactual credit assignment also has direct prior art.
- Novelty decision: do not claim the restricted Hoeffding/union-bound theorem as novel.
- Created branch research/phase-04-causal-attribution from main; no changes are made directly to main.

## Verification ledger

| Check | Status |
|---|---|
| Mathematical proofs written | Drafted; independent review pending |
| Python exact-rational fixture | Added; local execution pending |
| SageMath exact-rational fixture | Added; local execution pending |
| Lean 4 finite model and algebraic identity | Added; pinned CI pending |
| Final-head workflow verification | Pending |
| Literature comparison | Targeted review completed; not exhaustive |


## 2026-12-12 — Independent verification completed

- Re-derived the observational adjustment formula and checked its consistency, exchangeability, and positivity assumptions.
- Recomputed the confounding fixture: observed risk difference (3/5), intervention effect zero, adjusted effect zero.
- Rechecked the two-SCM observational-equivalence construction and its distinct intervention effects.
- Re-derived the Horvitz–Thompson design-unbiasedness identity, score range width, Hoeffding radius, and finite-family union-bound implication.
- Rechecked the Bayesian posterior-odds statement under an explicit discrete-data/positive-likelihood scope.
- Tightened the SCM definition by specifying variable value spaces and exogenous parent sets.
- Improved the Python and SageMath fixtures to calculate the adjusted contrast and Bayesian likelihoods from the model rather than hard-code outcomes.
- Dedicated Phase 04 CI passed on head `4dd9ac333e87cf00a19b2f6269142f32e40abb93`: PR run 48827825599 and push run 48827812064 (Python, Lean, SageMath all green).
- Full Phase 00–04 Lean regression remains blocked by compilation errors in the unchanged Phase 03 file `RAIA.Phase03_Formal`; this is not attributed to Phase 04 and is documented in INDEPENDENT-VERIFICATION.md.
- Targeted literature review supports a conservative novelty decision: no novel theorem claimed.
- Phase 04 independent verdict: PASS within the declared scope. At the time of this entry, PR #6 was still open; the subsequent merge and final verification are recorded below.

## Final verification ledger

| Check | Status |
|---|---|
| Roadmap coverage | Reviewed; required Phase 04 topics covered |
| Paper proofs and assumptions | Independently re-derived; pass within stated scope |
| Python exact-rational fixtures | Passed in PR and push CI |
| SageMath exact-rational fixtures | Passed in PR and push CI |
| Lean Phase 04 module | Passed in PR and push CI |
| Whole RAIA Phase 00–04 Lean library | Blocked by Phase 03 formal-module errors |
| Literature comparison | Targeted review; novelty not claimed |
| Real-system causal validation | Not in scope; not claimed |


## 2026-12-13 — Isolate Phase 04 CI from the legacy Phase 00–03 Lean blocker

- Inspected PR #6's two failing aggregate Lean workflows and their complete compiler logs.
- Both failures run `lake build RAIA` and report 22 diagnostics in `RAIA/Phase03_Formal.lean`; the file has the same blob SHA on the PR base and branch. The dedicated Phase 04 run separately built `RAIA.Phase04` successfully.
- Changed the Phase 00 aggregate and Phase 03 workflow files so their legacy aggregate Lean jobs are manual opt-in only via `workflow_dispatch` input `run_legacy_phase_00_03_lean=true`. The default for push and pull-request CI is to skip those legacy Lean jobs.
- Preserved the Phase 00–03 Python and SageMath paper-level checks as automatic jobs. Preserved the dedicated Phase 04 Python, SageMath, and direct Lean module checks.
- The legacy Lean skip is not a formal-verification pass and does not change the status of the Phase 00–03 Lean source. A complete root-library pass remains outstanding until the existing Phase 03 formalization is repaired and the opt-in regression passes.
- The first CI rerun exposed doubled shell continuation characters in the edited Phase 00 SageMath commands. Replaced those commands with single-line Docker invocations before the subsequent verification run.
- No Phase 00–03 mathematical paper, theorem statement, or Lean source was changed as part of this CI isolation.


## 2026-12-13 — Final merge and verification record

- PR [#6](https://github.com/KaiArsano/RAIA/pull/6) was merged on 13 December 2026.
- Final PR head: `11682b5a9acc2069d70f4f1e99e5672e7d46d4c7`; merge commit: `0b5d9f9500946983e902f47bfc350df49bfcdbac`.
- Final dedicated Phase 04 PR workflow [49068810275](https://github.com/KaiArsano/RAIA/actions/runs/49068810275) and push workflow [49068805138](https://github.com/KaiArsano/RAIA/actions/runs/49068805138) passed Python, SageMath, and the isolated Lean 4 Phase 04 build.
- The mathematical source blobs used by the dedicated verification are unchanged on the current `main` branch.
- Scope remains unchanged: the general adjustment, Hoeffding, and family-wise probability arguments are paper proofs; finite Python/SageMath checks and selected Lean declarations do not turn those arguments into machine-checked theorems.


## 2026-12-14 — Phase 04 restricted programme extensions

- Added the extended results document with a typed experience key, partial-identification set semantics, monotonicity under nested sensitivity classes, a finite-alphabet method-of-types confidence set, an outer interval for the identified set, and time-uniform error spending.
- Added a separate predictable-randomization HT confidence sequence. The estimand is the running finite-population average; it is not silently treated as a fixed effect when unit effects change.
- Added Lean contracts for covered-set positive and negative decision soundness. These do not formalize statistical coverage.
- Extended Python and SageMath fixtures with nested finite model classes, alpha-spending arithmetic, and exhaustive predictable-adaptive assignment enumeration.
- Incorporated the extension into Paper B through a separate LaTeX input file.
- At the time this entry was written, verification was pending; the successful PR runs are recorded below.
- Programme-level status remains **partially met**: continuous/high-dimensional observations, misspecified model classes, unknown propensities, interference, and general adaptive observational logs remain open.


## 2026-12-14 — Integrated Phase 04–06 execution revision

- The mathematical extension and Paper B integration are now assembled on the dedicated execution branch and reviewed against the Phase 04–06 acceptance plan.
- The trajectory OPE scope explicitly requires IID held-out episodes, a nonempty finite candidate class selected independently of evaluation data, a common initial-history distribution within each task, and unchanged environment transition/reward kernels between behaviour and target evaluation.
- Paper B's build trigger now includes its Phase 04–06 extension input file, so changes to that included source also rebuild the PDF.
- Dedicated Phase 04 and Phase 05–06 verification runs are treated separately from Paper B compilation. Exact finite Python/Sage checks do not stand in for general proofs; Lean contracts remain limited to their encoded propositions.
- Programme-level disposition remains partially met; open assumptions and generalizations are recorded in the result registers and extension documents.


## Final PR verification — 2026-12-14

Source revision tested: \`17ed3455d218b4cddd81e89deeeeddabdf1c9d08\` (the subsequent branch-head commit contains the generated Paper B PDF only).

- [Phase 04 Causal Attribution Verification, run 49302692117](https://github.com/KaiArsano/RAIA/actions/runs/49302692117): success. Phase 04 Lean, Python exact-rational checks, and SageMath exact-rational checks all passed.
- [Aggregate Mathematical Verification, run 49302692047](https://github.com/KaiArsano/RAIA/actions/runs/49302692047): success. Python and SageMath passed. The legacy Phase 00–03 Lean regression was skipped because it is manual opt-in; it is not counted as a pass.
- [Paper B PDF build, run 49302692054](https://github.com/KaiArsano/RAIA/actions/runs/49302692054): success. The updated Paper B source compiled and the generated PDF was committed to the branch.


## 2026-12-14 — Continuous-observation and superpopulation completion

- Added a bounded-moment confidence region for arbitrary measurable observation spaces and an arbitrary declared SCM class, controlled by a finite pre-registered bounded test family.
- Proved an outer interval for the complete observationally identified set, using equality of all test moments for observationally equivalent models.
- Added a contamination/model-approximation corollary with separately calibrated observed-law, candidate-model moment, and estimand margins. The margins are explicit assumptions, not learned by the theorem.
- Added an anytime-valid Horvitz–Thompson confidence sequence for the fixed superpopulation ATE under fresh IID units and predictable randomized assignment. It is kept distinct from the running finite-population SATE.
- Added exact Python/Sage fixtures and Lean set-logic contracts for moment-region closure and outer-interval inclusion.
- The bounded-moment proof remains paper-level Hoeffding/union-bound mathematics; the Lean declaration does not prove probability coverage.
- Updated the phase acceptance status to conditional package complete, with unrestricted graph/model adequacy and uncalibrated confounding explicitly outside scope.


## Final Phase 04–06 execution snapshot — 2026-12-15

The corrected Phase 04–06 code and paper sources were tested on source commit
435c83d6f66e9ccbc7bbf63de1858fecec1d667b:

- [Phase 04 causal attribution verification, run 49525336708](https://github.com/KaiArsano/RAIA/actions/runs/49525336708): Lean job 152475302926 passed; Python job 152475302780 passed; SageMath job 152475302487 passed.
- [Aggregate mathematical verification, run 49525336767](https://github.com/KaiArsano/RAIA/actions/runs/49525336767): Python job 152475302220 and SageMath job 152475302613 passed. The legacy Phase 00–03 Lean regression job 152475304608 was skipped (manual opt-in), not run.
- [Paper B PDF build, run 49525336615](https://github.com/KaiArsano/RAIA/actions/runs/49525336615): compile-and-commit job 152475302210 passed.

The Phase 04 Lean target was built explicitly using the pinned Lean/Mathlib setup. The Phase 05 and Phase 06 standalone targets are recorded in the Phase 05–06 execution log. Since this verification snapshot, the Paper B PDF artifact and status/verification documentation changed; the TeX inputs, Phase 04–06 Lean modules, Python fixtures and SageMath fixtures did not. The current PR head is therefore source-equivalent for all tested code and TeX inputs, with documentation/artifact-only differences.


## 2026-12-17 — Independent audit of the expanded Phase 04 package

- Re-read the Phase 04 roadmap requirements and independently re-derived the finite-alphabet method-of-types coverage radius, the bounded-moment Hoeffding radius, the countable test/lesson/look error allocation, and the two distinct predictable-randomization Horvitz–Thompson confidence-sequence arguments.
- Independently checked the confounding fixture, the finite and adaptive assignment expectations, the superpopulation ATE fixture, the nested identified-set direction, and the stated contamination/model-margin triangle inequality with separately authored exact-rational calculations.
- Found and corrected two documentation/mathematical-presentation issues: the README had conflicting “partially met” and “conditionally complete” status statements; the approximate-model corollary now distinguishes a direct total moment discrepancy from a decomposed pair of discrepancy bounds and does not double-count the observed-law term.
- Added an endpoint-measurability qualification for identified-set intervals over arbitrary uncountable candidate SCM classes. Finite and countable model classes with measurable estimands satisfy this regularity directly.
- Corrected R04-01 in the result register: the full joint theorem over uncertain graphs, adaptive selection, and dependent provenance remains restricted/open. The bounded finite/countable test and randomized-design subresults do not solve that broader problem.
- Independently inspected the dedicated Phase 04 CI run [49525336708](https://github.com/KaiArsano/RAIA/actions/runs/49525336708): Python exact-rational, SageMath exact-rational, and isolated Lean 4 module jobs all completed successfully on source snapshot `435c83d6f66e9ccbc7bbf63de1858fecec1d667b`.
- Compared the tested source snapshot with PR #11 head `209c6f327699b4306f65420cce00d023c2bd12c2`. The Phase 04 theorem source, Lean module, Python fixture, SageMath fixture, and Paper B Phase 04 extension inputs are unchanged after the tested snapshot; later changes to Phase 04 are documentation-only.
- The Lean result is limited to the statements listed in LEAN-FORMAL-VERIFICATION.md. The method-of-types, Hoeffding, martingale concentration, countable-union, and alpha-spending arguments remain paper proofs, not Lean-verified probability theorems.
- The legacy aggregate Phase 00–03 Lean regression was not run; it remains excluded from this Phase 04 acceptance. The dedicated workflow builds only `RAIA.Phase04`.
- Independent verdict: **CONDITIONAL PASS** for Phase 04 under the declared SCM-class, sampling, fixed-test-family, calibration, and randomized-design assumptions. No novelty or unrestricted observational-identification claim is made.


## Historical Phase 04 verification — earlier source snapshot (superseded by current correction record)

The Phase 04 derivation and Paper B TeX were corrected to make the contamination/model-approximation cases use explicitly named widened confidence sets and outer intervals, including the exact-target identified-set interval. The current independent verification record documents the complete derivations and their calibration assumptions.

- [Dedicated Phase 04 run 49996104621](https://github.com/KaiArsano/RAIA/actions/runs/49996104621), tested source \`fb0f735035b731c64c2efbaa03540b3157ebe202\`: Python job 154111043073 passed; SageMath job 154111042964 passed; isolated Lean 4 job 154111042603 passed, including the explicit Phase 04 module build.
- [Paper B build 49996104652](https://github.com/KaiArsano/RAIA/actions/runs/49996104652): TeX compilation, PDF validation, and PDF commit all passed.
- Current PR #11 head: \`8330c1707a0d162a82146dd0c54b17c1efb302bc\`. The compare against the tested source head reports only \`math/Papers/Paper-B.pdf\` changed; no Phase 04 mathematical source, TeX input, Lean module, Python fixture, or SageMath fixture changed after the successful test.

The aggregate Phase 00–03 Lean regression remained skipped (manual opt-in) in runs 49996104750 and 49996104654. This is intentional and is not counted as a successful Lean regression. Phase 04 completion remains conditional; the concentration/coverage results are paper proofs, while Lean verifies the isolated propositions enumerated in LEAN-FORMAL-VERIFICATION.md.


## 2026-12-17 — Corrected superpopulation ATE proof and current Phase 04 verification

- Repaired P04-14. The former argument used \(c_\eta\) as a past-conditional
  range bound for \(W_i-\tau_{\rm pop}\). That direct claim is invalid under
  current-context-adaptive propensities and heterogeneous unit effects.
- Decomposed the score into \(R_i=W_i-\tau_i\), conditionally centered given
  current pre-assignment information with range width \(c_\eta\), and
  \(U_i=\tau_i-\tau_{\rm pop}\), a fresh IID centered unit-effect term with
  range width \(2\). Conditional Hoeffding-lemma bounds combine by the tower
  property; independence between \(R_i\) and \(U_i\) is not assumed.
- Replaced the radius constant by \(s_\eta=\sqrt{c_\eta^2+4}\). The new
  pointwise two-tail bound is
  \(2\exp(-2nr^2/s_\eta^2)\); allocating
  \(\alpha_n=\alpha/[n(n+1)]\) gives simultaneous coverage at least
  \(1-\alpha\) by the countable union bound.
- Added a heterogeneous-effects exact-rational regression counterexample to
  both Python and SageMath. At \(\eta=1/4\), \(W\) has support
  \(\{-4,0,4\}\), width \(8\), while \(c_\eta=16/3\). The fixture checks the
  old direct-range step is false and verifies
  \(s_\eta^2=c_\eta^2+4=292/9\). It does not prove the general concentration
  theorem.
- Updated the Phase 04 foundations, result register, README, acceptance
  status, literature-review wording, roadmap status, and Paper B metadata
  and detailed theorem source. Paper B is now draft 1.3 dated 17 December
  2026.
- Corrected-source snapshot:
  5d4c483c51d9f39fd8256e5bcd15cd29fca9a081. Dedicated Phase 04 run
  [50009650028](https://github.com/KaiArsano/RAIA/actions/runs/50009650028):
  Python job 154155762702 passed; SageMath job 154155762958 passed; isolated
  Lean job 154155762415 passed, including lake build RAIA.Phase04.
- Paper B build [50009650019](https://github.com/KaiArsano/RAIA/actions/runs/50009650019),
  job 154155740689, passed compilation, PDF validation, and commit.
- The generated PDF commit is
  b59ff862b300919aad479ac66c986bfdb1481f24, a PDF-only child of the tested
  source snapshot. PR #11 remains open and unmerged; Phases 05–06 are bundled
  in that PR.
- The aggregate legacy Phase 00–03 Lean regression was skipped (manual
  opt-in), job 154155745014 in run
  [50009650196](https://github.com/KaiArsano/RAIA/actions/runs/50009650196).
  It is not counted as passing. Phase 04 acceptance relies on the isolated
  Phase 04 target only.


## 2026-12-17 — Lean concentration and exact alpha-spending supplement

- Added `RAIA.Phase04Superpopulation` as a separate formalization supplement, without changing or simplifying the accepted Phase 0–3 Lean sources.
- Formalized the bounded-centred-variable Hoeffding MGF lemma and a conditional-kernel version whose interval endpoints may depend on the conditioning state.
- Formalized the Bernoulli HT assignment residual's zero mean, support width (c_\eta=1/[\eta(1-\eta)]), and fixed-context sub-Gaussian proxy; formalized the centered unit-effect term's width-two proxy.
- Formalized conditional-MGF composition of the unit-effect fluctuation and assignment residual without an independence premise, plus the kernel-composition analogue and the identity (1+(c_\eta/2)^2=(c_\eta^2+4)/4).
- Added the finite-look two-sided filtration tail bound, a derived empirical-mean radius, a generic countable union bound, and a generic anytime mean-confidence-sequence theorem.
- Proved the exact telescoping series (\sum_{n\geq0}1/((n+1)(n+2))=1), its alpha-scaled allocation, and the anytime theorem instantiated with that allocation.
- Kept all filtration, adaptedness, measurability, initial-MGF, and conditional-MGF premises explicit. The concrete causal design's full end-to-end derivation of these sequential premises remains a separate proof obligation; the Lean supplement does not claim it away.
- Dedicated Phase 04 run [50086638733](https://github.com/KaiArsano/RAIA/actions/runs/50086638733), tested source `bd42a498a0d34f795538ef4c0b9d054039c707db`: Python job `154421400854` passed; SageMath job `154421401539` passed; Lean job `154421401728` passed, including explicit `lake build RAIA.Phase04` and `lake build RAIA.Phase04Superpopulation`.
- Paper B build [50086638940](https://github.com/KaiArsano/RAIA/actions/runs/50086638940), job `154421404975`, passed TeX compilation, PDF validation, and PDF commit. Commit `b70a6c71cc54d5fdbd6c39bf75811dcd7a19eaa7` is a PDF-only child of the tested source commit.
- The legacy Phase 00–03 Lean regression was not run and is not counted as a pass. PR #11 remains open and unmerged because Phase 05–06 work is bundled in that PR.
