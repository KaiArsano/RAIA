# RAIA Mathematical Research

This directory contains the mathematical research record for the Revocable AI Architecture (RAIA). Work follows the [mathematical roadmap](../docs/Plan/Math-Plan.md) and [research workflow](../docs/Plan/Workflow.md).

## Research sequence

The programme has twelve sequential mathematical phases. A phase may be explored before its dependencies are formally signed off, but it must not be declared complete until those dependencies are accepted.

| Phase | Subject | Status |
|---|---|---|
| 00 | Mathematical universe and formal preliminaries | Foundational deliverable merged and CI-verified |
| 01 | Modular intelligence and mathematical separability | Conditional foundation and regression suite pass; architecture-specific validation remains open |
| 02 | Data provenance and dependency mathematics | Graph-level conditional foundation passes; real-world capture validation remains open |
| 03 | Mathematical representation of experience | Research branch prepared; awaiting final CI and independent verification |
| 04 | Causal attribution and experience validation | Not started |
| 05 | Skill formation and cross-task generalization | Not started |
| 06 | Continual learning and knowledge stability | Not started |
| 07 | Selective forgetting and mathematical unlearning | Not started |
| 08 | Revocation, replacement and compositionality | Not started |
| 09 | Formal verification and mathematical audit | Not started |
| 10 | Computational complexity and mathematical optimization | Not started |
| 11 | Unified RAIA mathematical theory | Not started |

## Phase 00

- [Mathematical foundations](phase-00/FOUNDATIONS.md)
- [Result register](phase-00/RESULT-REGISTER.md)
- [Execution log](phase-00/EXECUTION-LOG.md)
- [Completion report](phase-00/PHASE-00-COMPLETION.md)
- [Lean 4 formal checks](phase-00/verification/lean/)
- [Python exact-arithmetic check](phase-00/verification/python/)
- [SageMath check](phase-00/verification/sage/)

## Phase 01 — Modular Intelligence and Mathematical Separability

- [Foundations](phase-01/FOUNDATIONS.md)
- [Literature review](phase-01/LITERATURE-REVIEW.md)
- [Result register](phase-01/RESULT-REGISTER.md)
- [Execution log](phase-01/EXECUTION-LOG.md)
- [Status and acceptance record](phase-01/PHASE-01-STATUS.md)

## Phase 02 — Data Provenance and Dependency Mathematics

- [Foundations](phase-02/FOUNDATIONS.md)
- [Literature review](phase-02/LITERATURE-REVIEW.md)
- [Result register](phase-02/RESULT-REGISTER.md)
- [Execution log](phase-02/EXECUTION-LOG.md)
- [Status and acceptance record](phase-02/PHASE-02-STATUS.md)
- [Python finite closure check](phase-02/verification/python/finite_dependency_closure.py)
- [SageMath finite closure check](phase-02/verification/sage/finite_dependency_closure.sage)

## Phase 01–02 independent verification

- [Independent verification report](phase-01-02/INDEPENDENT-VERIFICATION.md)
- [Open-problem resolution dossier](phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md)
- [Python finite checks](phase-01-02/verification/python/open_problem_checks.py)
- [SageMath finite checks](phase-01-02/verification/sage/open_problem_checks.sage)

## Phase 03 — Mathematical Representation of Experience

- [Phase 03 overview](phase-03/README.md)
- [Foundations and theorem statements](phase-03/FOUNDATIONS.md)
- [Literature review and novelty audit](phase-03/LITERATURE-REVIEW.md)
- [Result register](phase-03/RESULT-REGISTER.md)
- [Status and acceptance record](phase-03/PHASE-03-STATUS.md)
- [Execution log](phase-03/EXECUTION-LOG.md)
- [Lean 4 structural proof](phase-03/verification/lean/RAIA/Phase03.lean)
- [Python exact finite checks](phase-03/verification/python/experience_sufficiency.py)
- [SageMath exact finite checks](phase-03/verification/sage/experience_sufficiency.sage)
- [Figure generator](phase-03/verification/python/plot_phase03.py)
- [Generated predictive-quotient figure](phase-03/figures/phase03_predictive_quotient.svg)

The Phase 03 work is a mathematical foundation, not a runtime implementation or empirical compression benchmark. Candidate C03-1 remains a research direction with novelty unestablished until a deeper literature comparison and independent scrutiny.

## Research papers — Phases 00–02

- [Mathematical Foundations PDF](papers/RAIA_Phase_00_02_Mathematical_Foundations.pdf)
- [Mathematical Foundations LaTeX source](papers/RAIA_Phase_00_02_Mathematical_Foundations.tex)
- [Detailed derivations PDF](papers/RAIA_Phase_00_02_Detailed_Mathematical_Derivations.pdf)
- [Detailed derivations LaTeX source](papers/RAIA_Phase_00_02_Detailed_Mathematical_Derivations.tex)

## Research integrity

A computation is not a proof of a general theorem. A Lean-checked lemma establishes only the formal statement under its encoded assumptions. A candidate contribution is not called novel until it has been compared with relevant literature and independently reviewed. Failed or inconclusive checks must remain visible in the execution log. Later phases must not be marked complete while their mathematical dependencies remain unresolved.
