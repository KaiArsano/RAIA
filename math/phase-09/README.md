# Phase 09 — Formal Verification and Mathematical Audit

## Objective
Specify what an audit must establish, when its evidence contract is sound and complete, how multiple probabilistic checks accumulate risk, and what finite behavioral observations cannot establish about hidden system state.

## Main results
1. A five-obligation audit contract: controlled-storage removal, registered dependency treatment, unlearning fidelity, retained-capability constraints, and verifier reliability.
2. Conditional soundness and completeness theorems. The implications from evidence to system facts, and from facts to evidence, are explicit premises rather than being smuggled into the Boolean verifier.
3. A finite union-bound theorem for the probability of at least one audit-check error under a subadditive probability/risk functional. Independence is not required.
4. An observational-indistinguishability impossibility theorem: if two internal states have the same finite behavioral transcript but disagree on an internal forgetting predicate, no deterministic transcript-only decision rule can be both sound and complete for both.

## Deliverables
- [Mathematical foundations](FOUNDATIONS.md)
- [Result register](RESULT-REGISTER.md)
- [Targeted literature review](LITERATURE-REVIEW.md)
- [Novelty and scope assessment](NOVELTY-ASSESSMENT.md)
- [Lean 4 verification scope](LEAN-FORMAL-VERIFICATION.md)
- [Execution log](EXECUTION-LOG.md)
- [Phase status](PHASE-09-STATUS.md)
- [Standalone Lean project](verification/lean/)
- [Python exact-rational checks](verification/python/phase09_audit_checks.py)
- [SageMath exact-rational checks](verification/sage/phase09_audit_checks.sage)
- [Paper D source](../Papers/Paper-D.tex)

The results are conditional mathematical contracts, not evidence that a deployed service has a complete audit trail or a valid certificate. No novelty claim is made.
