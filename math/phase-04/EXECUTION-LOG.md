# Phase 04 — Execution log

## 18 December 2026 — Phase 04-only remediation

- Started from main and created a separate Phase 04-only branch; PR #11 is not the base of this branch.
- Used the independent 18 December audit as the remediation checklist.
- Preserved the existing SCM, potential-outcome, adjustment, partial-identification, and corrected superpopulation results.
- Added a standalone Phase 04 paper instead of changing the integrated Paper B source containing Phases 05–06.
- Added evidence-unit, calibration, pre-registration, and abstention requirements.
- Added Lean verification for decision soundness, family-wise false-acceptance control, unique-root accounting, individual-counterfactual non-identifiability, and a one-step conditional-kernel MGF bridge.
- The full sequential design-to-filtration bridge remains open and is not described as complete.
- Added a dedicated Phase 04 workflow that builds only Phase 04 Lean targets and does not run the legacy Phase 00–03 Lean regression.

## Acceptance ledger

| Obligation | Status |
|---|---|
| Mathematical Phase 04 scope | Conditional package retained |
| Independent evidence-unit definition | Added; arbitrary cluster inference remains out of scope |
| Calibration protocol | Added; numeric margins remain external assumptions |
| Individual episode attribution boundary | Counterexample and abstention rule added |
| Fixed/countable test-family boundary | Explicit; no uncountable VC/pseudodimension claim |
| Family-wise false-acceptance contract | Added in Phase04Assurance.lean |
| One-step causal-kernel MGF bridge | Added in Phase04KernelBridge.lean |
| Full sequential design-to-filtration bridge | Open; not claimed complete |
| Exact-head Python/Sage/Lean verification | Pending final remediation run |
| Standalone Phase 04 PDF | Pending final remediation run |

## 20 December 2026 — Reviewer-finding remediation

- Corrected the one-step kernel bridge so the assignment residual is evaluated at the exact unit produced by the unit-sampling kernel. The assignment kernel now returns only the assignment; `sameUnitAssignmentKernel` pairs it with the original unit through `Kernel.id`.
- Added `sameUnitAssignmentKernel_fst_eq` to prove the retained coordinate equals the assignment-kernel input almost surely. The bridge still has explicit conditional support, centering, measurability, integrability, and width premises; it is not promoted to a complete sequential sampling theorem.
- Renamed the root-accounting theorem to `adding_derivative_does_not_add_new_sampling_root` and corrected its description: it proves only set deduplication when an artifact reuses an existing root. It does not prove independence of distinct roots.
- Removed Lean linter/deprecation warnings found in the initial exact-head run where this could be done without changing theorem statements or assumptions.
- Added the Lean 4.36 `module` header to all four Phase 04 modules to remove the module-system advisory emitted by otherwise successful builds.
- Added explicit P04-09 through P04-16 rows to the result register, with individual proof status and assumptions. Paper-level theorems are not labelled Lean-verified.
- The first two CI attempts exposed compilation issues in the new same-unit helper. Those failures were used to correct the proof; no failed run is counted as verification. Exact-head CI for the final remediation revision remains pending.
