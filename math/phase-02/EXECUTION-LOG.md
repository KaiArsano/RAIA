# Phase 02 — Execution and Research Log

**Record version:** 0.4  
**Branch:** research/phase-01-02-separability-provenance  
**Final verified mathematical revision:** 78e9c5903d89516397ba7a789f95fbeee81a70f6  
**Scope:** Provenance definitions, graph theory, formal closure proofs, and finite verification.

## 1. Workflow compliance

- Re-read the mathematical roadmap, workflow, and Phase 00 foundations.
- Used the mathematical-verification allowance for Lean 4, Python, SageMath, and CI only.
- No RAIA implementation, model training, or practical AI experiment was performed.

## 2. Open questions resolved

All ten Phase 02 questions have individual resolutions in [OPEN-PROBLEM-RESOLUTIONS.md](../phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md). They cover typed derivation evidence, training-step/batch lineage, stochastic and optimizer state, artifact identity/versioning, lower/upper closure under incomplete traces, review-cost minimality, cycle handling, external-service boundaries, conditional cross-layer completeness, and the DAG sensitivity connection to behavior.

C02-1 is withdrawn as a broad novelty claim. Production capture coverage, provider lineage, actual reprocessing residuals, and successful unlearning remain downstream validation obligations.

## 3. Formal and finite verification

Lean 4 verifies:
- registered closure minimality, monotonicity, and idempotence;
- edge soundness and coverage implications;
- closure equality when both direct-edge conditions hold;
- dependency-relation monotonicity used by the lower/upper closure envelope.

Python and SageMath run independent exact-rational finite fixtures. Both check Markov-kernel perturbation inequalities, uncertain-edge closure envelopes, weighted conservative-closure minimality, and DAG sensitivity. Python additionally checks bounded-utility/TV inequalities, task-context overlap, backward state slicing, training-trace completeness, typed propagation policy, and opaque-boundary rejection.

The original Phase 02 graph fixture exhausts all 256 source subsets and all 6,561 nested source-set pairs.

## 4. Test correction history

An expanded SageMath run initially failed because Sage's QQ parent does not accept two-argument rational constructors such as \`QQ(1,2)\` and \`QQ(3,2)\`. The scripts were corrected to use exact divisions such as \`QQ(1)/QQ(2)\`. Those failed runs remain in the workflow history and are not counted as passing runs.

## 5. Final verification evidence

All three configured jobs passed on mathematical revision \`78e9c5903d89516397ba7a789f95fbeee81a70f6\`:

- [Push run 53](https://github.com/uzairjaved-prog/RAIA/actions/runs/47116488563): Python, Lean 4, SageMath — pass.
- [Pull-request run 54](https://github.com/uzairjaved-prog/RAIA/actions/runs/47116500511): Python, Lean 4, SageMath — pass.

A later roadmap-only wording correction changed the candidate labels to “research target (novelty unestablished)”; it did not change the Phase 01/02 mathematical files, Lean code, test scripts, or workflow.

## 6. Research boundary

Phase 02 is complete at graph-theoretic and conditional-guarantee scope. This does not prove that a production recorder is sound and coverage-complete, nor that graph closure itself performs successful machine unlearning.