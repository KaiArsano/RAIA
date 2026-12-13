# RAIA Mathematical Research

This directory contains the mathematical research record for the Revocable AI Architecture (RAIA). Work follows the [mathematical roadmap](../docs/Plan/Math-Plan.md) and [research workflow](../docs/Plan/Workflow.md).

## Research sequence

The programme has twelve sequential mathematical phases. A phase may be explored before its dependencies are formally signed off, but it must not be declared complete until those dependencies are accepted.

| Phase | Subject | Status |
|---|---|---|
| 00 | Mathematical universe and formal preliminaries | Foundational deliverable merged and CI-verified |
| 01 | Modular intelligence and mathematical separability | Conditional foundation and regression suite pass; architecture-specific validation remains open |
| 02 | Data provenance and dependency mathematics | Graph-level conditional foundation passes; real-world capture validation remains open |
| 03 | Mathematical representation of experience | Mathematical foundation and Python/Lean/SageMath CI verified; C03-1 novelty claim withdrawn after targeted audit |
| 04 | Causal attribution and experience validation | Phase 04 independent audit passed; dedicated Python, SageMath, and Lean checks passed; Phase 03 full-library Lean blocker disclosed; no novelty claim |
| 05 | Skill formation and cross-task generalization | Conditional foundation complete; isolated Lean 4, Python, and SageMath checks pass; no novelty claim |
| 06 | Continual learning and knowledge stability | Conditional foundation complete; isolated Lean 4, Python, and SageMath checks pass; no novelty claim |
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

- [Independent verification report](phase-01-02/INDEPENDENT-VERIFICATION.md): Lean proofs, exhaustive finite cross-checks, literature audit, and explicit limitations.
- [Open-problem resolution dossier](phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md): all 18 numbered resolutions, assumptions, and later validation obligations.
- [Python finite checks](phase-01-02/verification/python/open_problem_checks.py)
- [SageMath finite checks](phase-01-02/verification/sage/open_problem_checks.sage)

## Phase 03 — Mathematical Representation of Experience

- [Phase 03 overview](phase-03/README.md)
- [Foundations and theorem statements](phase-03/FOUNDATIONS.md)
- [Literature review and novelty audit](phase-03/LITERATURE-REVIEW.md)
- [C03-1 novelty assessment](phase-03/NOVELTY-ASSESSMENT.md)
- [RQ03-1 corrected theorem note and audit](phase-03/RQ03-1-RESEARCH-NOTE.md)
- [Consensus RQ03-1 literature synthesis](phase-03/CONSENSUS-RQ03-1-RESEARCH.md)
- [RQ03-2 focused novelty audit and Phase 03 completion decision](phase-03/RQ03-2-NOVELTY-AUDIT.md)
- [Result register](phase-03/RESULT-REGISTER.md)
- [Status and acceptance record](phase-03/PHASE-03-STATUS.md)
- [Independent verification report](phase-03/INDEPENDENT-VERIFICATION.md)
- [Lean 4 machine-verification report for the five review findings](phase-03/LEAN-FORMAL-VERIFICATION.md)
- [Lean 4 finite and measure-theory proof module](phase-00/verification/lean/RAIA/Phase03_Formal.lean)
- [Execution log](phase-03/EXECUTION-LOG.md)
- [Lean 4 structural proof](phase-03/verification/lean/RAIA/Phase03.lean)
- [Python exact finite checks](phase-03/verification/python/experience_sufficiency.py)
- [SageMath exact finite checks](phase-03/verification/sage/experience_sufficiency.sage)
- [Figure generator](phase-03/verification/python/plot_phase03.py)
- [Generated predictive-quotient figure](phase-03/figures/phase03_predictive_quotient.svg)

Phase 03 is complete as a mathematical-foundation deliverable, without a novel theorem contribution. Its five independent-review proof requests are now formalized in Lean 4; see [the machine-verification report](phase-03/LEAN-FORMAL-VERIFICATION.md). C03-1 is retained as a valid synthesis/specification, but its novelty claim has been withdrawn. RQ03-1's restricted identities and continuation quotient are recorded as established-mathematics specializations; the general recurrent operational problem remains open. The second audit and roadmap-based acceptance decision are in [RQ03-2-NOVELTY-AUDIT.md](phase-03/RQ03-2-NOVELTY-AUDIT.md). This does not complete the wider Phase I mathematical programme.


## Phase 04 — Causal Attribution and Experience Validation

- [Phase 04 overview](phase-04/README.md)
- [Mathematical foundations](phase-04/FOUNDATIONS.md)
- [Result register](phase-04/RESULT-REGISTER.md)
- [Targeted literature review](phase-04/LITERATURE-REVIEW.md)
- [Candidate novelty assessment](phase-04/NOVELTY-ASSESSMENT.md)
- [Independent verification record](phase-04/INDEPENDENT-VERIFICATION.md)
- [Lean 4 formal-verification scope](phase-04/LEAN-FORMAL-VERIFICATION.md)
- [Execution log](phase-04/EXECUTION-LOG.md)
- [Python exact-rational checks](phase-04/verification/python/phase04_causal_validation.py)
- [SageMath exact-rational checks](phase-04/verification/sage/phase04_causal_validation.sage)
- [Lean 4 finite SCM and Horvitz–Thompson identity](phase-00/verification/lean/RAIA/Phase04.lean)

Phase 04's mathematical scope has passed independent review on `research/phase-04-causal-attribution`. The dedicated Python, SageMath, and Lean Phase 04 jobs pass on the audited mathematical/code source head `e51a8023b6b62fc8667ce2e78d02be94b6785471`. The foundation distinguishes observational association from intervention effects, proves a restricted randomized finite-population confidence bound on paper, and records explicit abstention conditions. Its confidence-control ingredients are not claimed as novel. The broader root Lean build remains blocked by compilation errors in the separate `RAIA.Phase03_Formal` module; Phase 04 does not claim a whole-library build pass. See [the independent verification record](phase-04/INDEPENDENT-VERIFICATION.md).



## Phase 05 — Skill Formation and Cross-Task Generalization

- [Phase 05 overview](phase-05/README.md)
- [Mathematical foundations](phase-05/FOUNDATIONS.md)
- [Result register](phase-05/RESULT-REGISTER.md)
- [Targeted literature review](phase-05/LITERATURE-REVIEW.md)
- [Novelty assessment](phase-05/NOVELTY-ASSESSMENT.md)
- [Lean 4 verification scope](phase-05/LEAN-FORMAL-VERIFICATION.md)
- [Internal verification record](phase-05/INTERNAL-VERIFICATION.md)
- [Execution log](phase-05/EXECUTION-LOG.md)
- [Phase status](phase-05/PHASE-05-STATUS.md)
- [Python exact-rational checks](phase-05/verification/python/phase05_skill_transfer.py)
- [SageMath exact-rational checks](phase-05/verification/sage/phase05_skill_transfer.sage)
- [Standalone Lean 4 project](phase-05/verification/lean/)

Phase 05's conditional transfer analysis compares two finite discounted MDPs under common state/action spaces, discount, and initial law. It derives a fixed-policy simulation bound and transfers a source advantage interval to a target task, with separate positive, negative, and abstention decisions. Guarded skill composition is limited to unique state routing. Established ingredients are not claimed as novel. The standalone Lean project is isolated from the legacy Phase 00–03 library.

## Phase 06 — Continual Learning and Knowledge Stability

- [Phase 06 overview](phase-06/README.md)
- [Mathematical foundations](phase-06/FOUNDATIONS.md)
- [Result register](phase-06/RESULT-REGISTER.md)
- [Targeted literature review](phase-06/LITERATURE-REVIEW.md)
- [Novelty assessment](phase-06/NOVELTY-ASSESSMENT.md)
- [Lean 4 verification scope](phase-06/LEAN-FORMAL-VERIFICATION.md)
- [Internal verification record](phase-06/INTERNAL-VERIFICATION.md)
- [Execution log](phase-06/EXECUTION-LOG.md)
- [Phase status](phase-06/PHASE-06-STATUS.md)
- [Python exact-rational checks](phase-06/verification/python/phase06_memory_stability.py)
- [SageMath exact-rational checks](phase-06/verification/sage/phase06_memory_stability.sage)
- [Standalone Lean 4 project](phase-06/verification/lean/)

Phase 06 formalizes a finite protected skill registry, one-for-one replacement under a capacity bound, a cumulative stability budget given per-update performance-drift certificates, a plasticity/stability accounting lower bound, and an average-regret identity. It distinguishes record preservation from behavioral non-interference and proves a finite-capacity limitation. These results are not claimed as novel or as a general solution to catastrophic forgetting.

## Phase 05–06 verification isolation

The dedicated [Phase 05–06 workflow](../.github/workflows/phase-05-06-verification.yml) builds each standalone Lean target separately and runs the associated Python and SageMath checks. [Verification run 49081347392](https://github.com/KaiArsano/RAIA/actions/runs/49081347392) passed all four jobs on source commit `be5dd99a5df52405218913a651f9664046ecfb16`: Lean Phase 05, Lean Phase 06, Python exact-rational checks, and SageMath exact-rational checks. It did not import or build the legacy Phase 00–03 Lean code. Both phases are complete at their explicitly conditional mathematical scope; the external reviews and empirical/architecture-level obligations described in their status reports remain open.


## Research paper draft — Phases 00–02

- [PDF: Mathematical Foundations for Modular Separability and Provenance-Aware Revocation](papers/RAIA_Phase_00_02_Mathematical_Foundations.pdf)
- [LaTeX source](papers/RAIA_Phase_00_02_Mathematical_Foundations.tex)

Research note draft 0.1. This paper synthesizes the Phase 00–02 mathematical foundations and conditional results. It does not claim successful machine unlearning, production capture completeness, external peer review, or novelty for the broad Phase 01–02 candidate claims. The PDF is built from the committed LaTeX source by the paper workflow.

## Detailed derivations paper — audit-informed revision 0.2

- [Detailed mathematical derivations — PDF](papers/RAIA_Phase_00_02_Detailed_Mathematical_Derivations.pdf)
- [Detailed mathematical derivations — LaTeX source](papers/RAIA_Phase_00_02_Detailed_Mathematical_Derivations.tex)

This expanded paper gives step-by-step derivations for the Phase 00 state model, Phase 01 non-interference and sensitivity bounds, stochastic perturbation recurrence, Phase 02 dependency closure and uncertainty envelope, DAG error propagation, and the qualified cyclic fixed-point estimate. It incorporates the independent audit correction to O01-04, including the changed-layer activation factor, and states the complete-metric-space, self-map, contraction, and residual assumptions for O02-10. It is a mathematical research note, not a claim of production implementation or successful machine unlearning.

The corresponding audit correction and verification changes are tracked in [PR #3](https://github.com/uzairjaved-prog/RAIA/pull/3). The PDF is generated from the committed source by the paper-build workflow.

## Research integrity

A computation is not a proof of a general theorem. A Lean-checked lemma establishes only the formal statement under its encoded assumptions. A candidate contribution is not called novel until it has been compared with relevant literature and independently reviewed.

The status of each result is explicit. Failed or inconclusive checks are retained in the execution log rather than silently removed. Later phases must not be marked complete while their mathematical dependencies remain unresolved.
