# Phase 02 — Execution and Research Log

**Record version:** 0.2  
**Branch:** research/phase-01-02-separability-provenance  
**Scope:** Provenance definitions, graph theory, formal closure proofs, and finite verification.

## 1. Workflow compliance

- Re-read the roadmap, workflow, and Phase 00 foundations.
- Used the approved mathematical-verification exception for Lean 4, Python, SageMath, and CI only.
- No RAIA implementation, model training, or practical AI experiment was performed.

## 2. Research decisions

- Kept artifacts, activities, usage, generation, and derivations conceptually distinct.
- Used finite nonempty-input directed hyperedges for multi-input derivations; empty-input generation is represented as a source artifact.
- Required influence justification for derivation; co-occurrence or same-activity usage alone is insufficient.
- Used OR propagation for the revocation inspection closure: one affected input causes the output to be examined.
- Distinguished the inspection closure from the set that must be deleted.
- Defined edge soundness and coverage completeness relative to an independently specified actual dependency relation.

## 3. Finite test fixture

The eight-artifact fixture contains multi-input derivations, a downstream chain, an independent branch, and a cycle. Python and SageMath test all 256 source subsets, all 6,561 nested source-set pairs, closure minimality, forward closure, idempotence, monotonicity, finite iteration bounds, and missing/spurious edge cases. The two implementations also use distinct closure algorithms for cross-checking.

## 4. Verification history and correction record

During the expanded finite-test iteration, an assertion used an incorrect baseline for the spurious-edge counterexample: it compared the registered spurious-edge graph with an actual relation that still contained the extra dependency introduced for the separate missing-edge example. The test comparison was corrected so that the missing-edge and spurious-edge examples use separate baselines. This was a test-fixture correction, not a counterexample to the closure theorem.

Superseded/cancelled workflow runs 21–24 are not counted as successful verification.

## 5. Verification outcome

The Phase 01–02 source and documentation revision f5946aa3f1612ed01505f7732610aec371892805 passed all configured checks:
- Push run 27: Python, Lean 4, SageMath — all passed.
- PR run 28: Python, Lean 4, SageMath — all passed.

Run 27: https://github.com/uzairjaved-prog/RAIA/actions/runs/47110788513  
Run 28: https://github.com/uzairjaved-prog/RAIA/actions/runs/47110798001

The finite fixture is synthetic; it does not measure actual provenance-capture completeness or validate a real training pipeline.

## 6. Research status

The Phase 02 graph-level mathematical deliverables are complete at their declared conditional scope. The formalization does not prove that a real capture mechanism satisfies soundness or coverage completeness, nor that graph closure itself achieves machine unlearning.