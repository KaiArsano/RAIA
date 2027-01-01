# Phase 10 — Lean 4 Formal-Verification Scope

The standalone Lean target formalizes the selective-operation cost, the affine locality bound with a no-op request allowance, request-level root lookup, and the lifecycle comparison including index construction and refresh.

## Formalized declarations

- selectiveCost: additive discovery, unlearning, checkpoint, retained-state, request, assurance, and verification work.
- localCoefficient: the explicit coefficient induced by edge, checkpoint, retained-state, request, and assurance bounds.
- selective_cost_local_affine_upper_bound: selective work is at most K*m plus the explicit request-rate cost for the no-op/non-local request budget r0. The premise is r <= t*m + r0, not r <= t*m.
- selective_cost_with_root_lookup_affine_upper_bound: adding one root lookup per request changes the coefficient to K' = K + c_root*t and the fixed term to H = (c_r+c_root)*r0.
- amortizedSelectiveBatchCost: total selective cost for B maintenance operations plus index construction and cumulative refresh costs.
- fullRetrainingBatchCost: the full-retraining reference for the same B operations.
- selective_cost_beats_full_retraining: if the per-operation cost is bounded by K'*m+H, m <= rho*n, and B*(K'*rho*n+H)+I_build+I_refresh < B*c_full*n, then the full selective lifecycle cost is strictly lower than the like-for-like full-retraining batch cost.
- selective_cost_update_lower_bound: C_selective >= u*m inside the declared additive cost function.
- dense_closure_removes_advantage: the model's dense-closure accounting regime.
- unindexedDiscoveryCost and global_scan_removes_advantage: the model's global-scan accounting regime.
- indexStorage: persistent index memory accounting.

The generic batch theorem is connected to the two affine upper-bound lemmas: the local cost lemma provides K*m+c_r*r0, and the root-lookup lemma adds c_root*r and derives K'*m+H. The lifecycle inequality then charges index build and refresh instead of treating them as free.

## Build

From math/phase-10/verification/lean:

- lake update
- lake build RAIA.Phase10

## Exclusions and interpretation

Lean formalizes integer arithmetic conditional on the cost model. It does not establish realistic rate constants, a production provenance index, complete lineage coverage, correct root lookup, statistical validity of assurance estimates, or measured runtime. The dense-closure and global-scan results are accounting lower bounds inside the declared additive model, not algorithm-independent lower bounds.
