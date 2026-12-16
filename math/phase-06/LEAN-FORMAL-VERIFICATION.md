# Phase 06 — Lean 4 Machine-Verification Scope

**Toolchain:** Lean 4 v4.36.0  
**Mathlib:** v4.36.0  
**Project:** math/phase-06/verification/lean  
**Target:** RAIA.Phase06

## Formalized declarations

- `replaceOptional_preserves_protected`: if the victim is not protected and the protected set is contained in memory, the one-for-one replacement preserves the protected subset.
- `replaceOptional_card`: if the victim is retained and the candidate is new, replacement preserves cardinality.
- `replaceOptional_retains_candidate`: the inserted candidate is in the new set.
- `bounded_memory_cannot_retain_every_skill`: a finite type whose cardinality exceeds capacity cannot be wholly contained in a retained finite set whose cardinality is at most capacity.
- `accumulated_stability_budget`: a finite sum of per-step absolute drift bounds bounds the absolute cumulative drift.
- `stability_plasticity_lower_bound`: certified lower-bounded gains and upper-bounded retention losses imply the stated net-change lower bound.
- `average_regret_bound`: a cumulative regret upper bound implies the corresponding average upper bound for a positive horizon.

## Explicit exclusions

The project does not prove that any actual neural or modular model has the required per-step performance-drift bounds, that record preservation implies behavioral preservation, that a particular update algorithm attains sublinear regret, or that the one-slot-per-skill memory model is optimal. These remain open or assumption-bearing obligations.

The project imports Mathlib only. It does not import or build the central RAIA Lean library or any Phase 00–04 module. No `sorry`, `admit`, or user-added axioms are intended.


## Extension declaration

The extension branch adds dependency_head_drift_bound. It proves that if a nonnegative sensitivity constant scales a movement quantity and that movement is bounded by a path-derived bound, then the resulting scalar drift is bounded by the scaled path bound. The proof does not formalize a DAG, enumerate dependency paths, certify model completeness, or derive sensitivity/movement constants for an implementation. The path-sum and Hedge results remain paper proofs.


## CI result for the extension declaration

The [isolated Phase 05–06 verification run 49302692066](https://github.com/KaiArsano/RAIA/actions/runs/49302692066) completed successfully on source commit \`17ed3455d218b4cddd81e89deeeeddabdf1c9d08\`. The Phase 06 Lean module compiled successfully, including \`dependency_head_drift_bound\`. This is a scalar bound-composition result; it does not formalize the execution DAG or certify architecture-specific dependencies and constants.


## Advanced tracking and capacity declarations

The completed extension source also contains:

- `regret_bound_from_potential`: converts a supplied exponential-weights potential inequality into its divided regret form.
- `omitted_skill_forces_linear_regret`: a finite-cardinality witness that an omitted skill can force regret equal to the horizon under the one-slot/no-reload model.
- `tracking_regret_with_registry_gap`: adds an explicit registry-projection loss gap to an in-pool tracking bound.

These declarations do not formalize the fixed-share path-prior potential proof, the Exp3 expected-regret proof, the DAG path-sum induction, the policy-TV simulation corollary, or a concrete architecture. The full online-learning and sensitivity arguments remain paper proofs, with exact finite fixtures.


## Final isolated compiler verification — 2026-12-15

The corrected Phase 06 module passed its explicit standalone build in
[workflow 49525336602](https://github.com/KaiArsano/RAIA/actions/runs/49525336602),
job 152475302245, on source snapshot
435c83d6f66e9ccbc7bbf63de1858fecec1d667b. The
executed command was lake build RAIA.Phase06. This confirms the current
Phase 06 Lean source compiles under the pinned Lean 4.36.0 and Mathlib
dependencies used by CI.

The successful declarations include the corrected potential-to-regret
algebra and weighted resident-storage lower bound. Compilation does not
formalize the full fixed-share or Exp3 potential proof, the availability
segmentation theorem beyond finite-sum composition, the full dependency-DAG
recursion, or architecture-specific behavioural preservation.
