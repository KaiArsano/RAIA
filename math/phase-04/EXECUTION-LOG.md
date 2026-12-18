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
| Exact-head Python/Sage/Lean verification | Pending workflow |
| Standalone Phase 04 PDF | Pending workflow |
