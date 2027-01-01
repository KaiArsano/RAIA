# Phase 10 — Computational Complexity and Mathematical Optimization

## Objective

Characterize when selective maintenance can be cheaper than rebuilding the complete learning system, and prove regimes in which locality cannot provide a cost advantage after request-level and index lifecycle work are included.

## Cost model

Let:

- n be the total system-size workload proxy;
- m be the number of affected persistent components in the provenance closure;
- e be the affected dependency edges traversed;
- q be affected checkpoints;
- w be retained-state volume that must be read or carried through the operation;
- r be the number of requests, including no-op requests;
- g be the normalized strength/precision level of the required assurance;
- r0 be a fixed allowance for no-op or otherwise non-local requests.

The selective-operation cost includes indexed component discovery, edge traversal, unlearning, checkpoint and retained-state processing, request work, assurance strength, and verification. Each request also incurs an initial closure-root lookup.

## Main results

1. **Affine locality bound:** if e<=d*m, q<=k*m, w<=s*m, r<=t*m+r0, and g<=G, then selective cost is at most K*m+c_r*r0. This remains meaningful when m=0 and r is nonzero.
2. **Root-lookup bound:** adding one root lookup per request yields C_operation<=K'*m+H, where K'=K+c_root*t and H=(c_r+c_root)*r0.
3. **Lifecycle-amortized efficiency:** over B comparable operations, selective lifecycle work includes B*C_operation plus index construction and cumulative refresh. If m<=rho*n and B*(K'*rho*n+H)+I_build+I_refresh < B*c_full*n, the total selective lifecycle cost is strictly below B full-retraining operations.
4. **Dense-closure accounting regime:** when m=n and the declared per-component update rate is at least the full-retraining rate, the additive model gives no selective-cost advantage.
5. **Unindexed-discovery accounting regime:** if closure discovery scans all n components at a rate at least the full-retraining rate, discovery alone reaches the full-retraining reference.

The first two Lean bounds yield the per-operation premise used by the lifecycle theorem. The lifecycle theorem explicitly charges index construction and refresh, and compares the same number B of operations on both sides. Index memory remains a separate resource constraint.

## Deliverables

- [Mathematical foundations](FOUNDATIONS.md)
- [Result register](RESULT-REGISTER.md)
- [Targeted literature review](LITERATURE-REVIEW.md)
- [Novelty and scope assessment](NOVELTY-ASSESSMENT.md)
- [Lean 4 formal-verification scope](LEAN-FORMAL-VERIFICATION.md)
- [Execution log](EXECUTION-LOG.md)
- [Phase status](PHASE-10-STATUS.md)
- [Standalone Lean project](verification/lean/)
- [Python exact-arithmetic checks](verification/python/phase10_complexity_checks.py)
- [SageMath exact-arithmetic checks](verification/sage/phase10_complexity_checks.sage)
- [Paper E source](../Papers/Paper-E.tex)

These are conditional results in a declared cost model, not benchmark measurements or claims about a deployed index. The dense-closure and global-scan claims are accounting bounds within the model, not algorithm-independent lower bounds.
