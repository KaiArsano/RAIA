# Phase 03 — Mathematical Representation of Experience

- [Foundations and theorem statements](FOUNDATIONS.md)
- [Literature review and C03-1 novelty audit](LITERATURE-REVIEW.md)
- [Dedicated C03-1 novelty assessment](NOVELTY-ASSESSMENT.md)
- [RQ03-1 corrected theorem note and audit](RQ03-1-RESEARCH-NOTE.md)
- [Consensus research synthesis](CONSENSUS-RQ03-1-RESEARCH.md)
- [RQ03-2 focused novelty audit and Phase 03 completion decision](RQ03-2-NOVELTY-AUDIT.md)
- [Result register](RESULT-REGISTER.md)
- [Status and acceptance record](PHASE-03-STATUS.md)
- [Independent verification report](INDEPENDENT-VERIFICATION.md)
- [Lean 4 machine-verification report — five independently reviewed results](LEAN-FORMAL-VERIFICATION.md)
- [Lean 4 finite and measure-theory theorem module](../phase-00/verification/lean/RAIA/Phase03_Formal.lean)
- [Execution log](EXECUTION-LOG.md)
- [Lean 4 Phase 03 structural proof](verification/lean/RAIA/Phase03.lean)
- [Lean 4 RQ03-1 marked-state and continuation-quotient theorems](../phase-00/verification/lean/RAIA/RQ03_1.lean)
- [Python exact Phase 03 checks](verification/python/experience_sufficiency.py)
- [Python RQ03-1 finite checks](verification/python/rq03_1_lineage_predictive.py)
- [SageMath exact Phase 03 checks](verification/sage/experience_sufficiency.sage)
- [SageMath RQ03-1 finite checks](verification/sage/rq03_1_lineage_predictive.sage)
- [Figure generator](verification/python/plot_phase03.py)
- [Generated predictive-quotient figure (SVG)](figures/phase03_predictive_quotient.svg)

**Acceptance:** Phase 03 is complete as a mathematical-foundation deliverable, without a novel theorem contribution. C03-1 is retained as a valid synthesis/specification, but its novelty claim has been withdrawn after a targeted prior-art audit. RQ03-2 records the second focused search, a counterexample to the proposed query-cardinality switching penalty, and the roadmap-based completion decision.

**RQ03-1 update:** The follow-on work proves a minimal exact marked predictive/lineage representation, a conditional rate-distortion identity, and a causal lineage-innovation chain-rule identity. These are valid specializations of established mathematics, not claimed as novel. The deterministic continuation-quotient theorem is a Myhill–Nerode-style result directly covered by Selvitella (2026-12-03), so no novelty is claimed. A general stochastic operational theorem for arbitrary recursively propagating encoders with switching queries and exact evolving provenance remains open.

The five results requested by the independent review are now formalized in Lean 4: finite POMDP filtering with joint observation/outcome evidence; the measure-theoretic bounded-utility TV inequality; full and capped approximate-transformation composition; the finite conditional rate-distortion identity; and the finite sequential information chain rule. Their exact assumptions and scope are recorded in [LEAN-FORMAL-VERIFICATION.md](LEAN-FORMAL-VERIFICATION.md). This is mathematical research and verification material, not a RAIA runtime or empirical system evaluation.
