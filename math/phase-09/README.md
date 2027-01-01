# Phase 09 — Formal Verification and Mathematical Audit

## Objective

Specify the state-transition properties an audit must establish, define the verifier over the initial state, post-request state, and exact requirement specification, connect the final decision to false-positive and false-negative error events, and state what finite behavioral observations cannot establish about hidden system state.

## Main results

1. A five-obligation specification: controlled-storage removal, registered dependency treatment, unlearning fidelity, retained-capability constraints, and verifier reliability.
2. A typed verifier V(S,S',Q) that accepts exactly when the five state-indexed evidence procedures pass for the same specification Q.
3. Conditional soundness and completeness theorems. Each evidence-to-fact and fact-to-evidence implication is an explicit premise.
4. A statistical audit model with five outcome-dependent truth values and five evidence decisions. False-positive and false-negative events are each proved to imply at least one component decision error.
5. Both global error probabilities are bounded by the sum of the five supplied component-error bounds using finite-union subadditivity; no independence assumption is required.
6. An observation-collision impossibility theorem: two internal states with the same finite behavioral transcript but different hidden forgetting status cannot both be classified exactly by a deterministic transcript-only decision rule.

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

The results are conditional mathematical contracts, not evidence that a deployed service has a complete audit trail or valid certificate. The component-error probabilities must be established by a justified test and sampling procedure; this phase does not calibrate them or make a production-audit claim.
