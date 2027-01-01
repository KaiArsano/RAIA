# Phase 10 — Lean 4 Formal-Verification Scope

The standalone Lean target formalizes the arithmetic cost model and its conditional bounds.

## Formalized declarations
- selectiveCost: the additive discovery, unlearning, checkpoint, retained-state, concurrency, assurance, and verification work model.
- localCoefficient: the explicit coefficient induced by degree, checkpoint, retained-state, request, and assurance bounds.
- fullRetrainingCost: the reference cost c_full*n.
- selective_cost_local_upper_bound: C_selective<=K*m under the declared component-locality premises.
- selective_cost_beats_full_retraining: the strict advantage result under m<=rho*n and K*rho<c_full.
- selective_cost_update_lower_bound: C_selective>=u*m.
- dense_closure_removes_advantage: if m=n and u>=c_full, selective cost is no smaller than full retraining.
- unindexedDiscoveryCost and global_scan_removes_advantage: global-scan discovery can itself erase the benefit.

## Build
From math/phase-10/verification/lean:
lake update
lake build RAIA.Phase10

## Exclusions
Lean formalizes the integer arithmetic conditional on the cost model. It does not establish realistic rate constants, a production provenance index, full lineage coverage, statistical validity of assurance estimates, or benchmark performance. Index memory and amortized build/refresh costs are specified separately in the foundations and must be included in a deployment-specific optimization.
