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
| 04 | Causal attribution and experience validation | Conditional package complete; **programme-level target partially met**. Paper B adds a coverage-set decision theorem; general confidence-set construction and adaptive/dependent-data validation remain open |
| 05 | Skill formation and cross-task generalization | Conditional package complete; **programme-level target partially met**. Paper B adds a balanced-sample finite-MDP distance certificate and guard-composition lemma; skill acquisition and option-level transfer remain open |
| 06 | Continual learning and knowledge stability | Conditional package complete; **programme-level target partially met**. Paper B adds a Lipschitz dependency-drift theorem; implementation-level dependency certificates and algorithmic regret guarantees remain open |
| 07 | Selective forgetting and mathematical unlearning | Conditional package prepared; independent review and upstream sign-off pending |
| 08 | Revocation, replacement and compositionality | Conditional operator-algebra package prepared; Phase 07 and independent review pending |
| 09 | Formal verification and mathematical audit | Conditional audit package; Lean 4/Python/SageMath CI and Paper D build passed; independent review and upstream sign-off pending |
| 10 | Computational complexity and mathematical optimization | Conditional locality-cost package; Lean 4/Python/SageMath CI and Paper E build passed; independent review and upstream sign-off pending |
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

Phase 04 passed independent mathematical review and PR #6 was merged on 13 December 2026. Final dedicated PR run [49068810275](https://github.com/KaiArsano/RAIA/actions/runs/49068810275) and push run [49068805138](https://github.com/KaiArsano/RAIA/actions/runs/49068805138) passed the Python, SageMath, and isolated Lean Phase 04 jobs on final PR head `11682b5a9acc2069d70f4f1e99e5672e7d46d4c7`. The paper's general adjustment, Hoeffding, and family-wise probability results remain paper proofs; selected finite constructions and identities are Lean-checked. No novelty claim is made. See [the independent verification record](phase-04/INDEPENDENT-VERIFICATION.md).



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

Phase 05's conditional transfer analysis applies the fixed-policy discounted simulation bound to the same stationary Markov skill and baseline policies on aligned state/action spaces, discount, and initial law. The source-advantage interval supports positive, negative, or abstaining decisions when source coverage and discrepancy certificates are valid. Temporally extended or history-dependent skills need a Markov-preserving augmented state with all premises re-established, or a separate semi-MDP proof. Guarded skill composition remains a statewise routing contract, not a trajectory-level return theorem. No novelty claim is made.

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

The dedicated [Phase 05–06 workflow](../.github/workflows/phase-05-06-verification.yml) builds each standalone Lean target separately and runs the associated Python and SageMath checks. [Verification run 49081347392](https://github.com/KaiArsano/RAIA/actions/runs/49081347392) passed all four jobs on source commit `be5dd99a5df52405218913a651f9664046ecfb16`: Lean Phase 05, Lean Phase 06, Python exact-rational checks, and SageMath exact-rational checks. These checks establish only the declarations and finite fixtures in those projects. Phases 05 and 06 are complete at their explicitly conditional mathematical scope; external review, empirical certificate validity, architecture-level behavioural isolation, and algorithm-specific guarantees remain open.



## Phase 07 — Selective Forgetting and Mathematical Unlearning

- [Mathematical foundations](phase-07/FOUNDATIONS.md)
- [Result register](phase-07/RESULT-REGISTER.md)
- [Targeted literature review](phase-07/LITERATURE-REVIEW.md)
- [Novelty and scope assessment](phase-07/NOVELTY-ASSESSMENT.md)
- [Lean 4 verification scope](phase-07/LEAN-FORMAL-VERIFICATION.md)
- [Execution log](phase-07/EXECUTION-LOG.md)
- [Phase status](phase-07/PHASE-07-STATUS.md)
- [Lean project](phase-07/verification/lean/)
- [Python exact-rational checks](phase-07/verification/python/phase07_unlearning_checks.py)
- [SageMath exact-rational checks](phase-07/verification/sage/phase07_unlearning_checks.sage)
- [Paper C source](Papers/Paper-C.tex)

Phase 07 defines exact and approximate unlearning against retained-index retraining over a declared full persistent state. It proves projection and bounded-score consequences and a conditional hybrid-kernel TV composition bound. The dependency-aware theorem requires sound/complete in-scope lineage and valid coverage of every affected component. Python exact fixtures passed locally; Lean/SageMath CI and independent review are pending. No implementation, empirical success, or novelty claim is made.



## Phase 08 — Revocation, Replacement, and Compositionality

- [Mathematical foundations](phase-08/FOUNDATIONS.md)
- [Result register](phase-08/RESULT-REGISTER.md)
- [Targeted literature review](phase-08/LITERATURE-REVIEW.md)
- [Novelty and scope assessment](phase-08/NOVELTY-ASSESSMENT.md)
- [Lean 4 formal-verification scope](phase-08/LEAN-FORMAL-VERIFICATION.md)
- [Execution log](phase-08/EXECUTION-LOG.md)
- [Phase status](phase-08/PHASE-08-STATUS.md)
- [Standalone Lean 4 project](phase-08/verification/lean/)
- [Python exhaustive finite checks](phase-08/verification/python/phase08_operator_algebra.py)
- [SageMath finite checks](phase-08/verification/sage/phase08_operator_algebra.sage)
- [Combined Paper C source](Papers/Paper-C.tex)

Phase 08 defines a monotone tombstone-set transition over immutable artifact identifiers. Its exact composition identity gives idempotence, commutativity, and a canonical finite-batch normal form for artifact membership. The result explicitly excludes same-slot write confluence and conditions semantic no-resurrection on complete provenance and closure before activation. Dedicated GitHub Actions run 52277284569 passed Python exhaustive checks and SageMath finite cross-checks. The corrected Lean source is awaiting its final CI build. Independent review and Phase 07 sign-off remain pending.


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


## Research paper B — Phases 04–06

- [LaTeX source](Papers/Paper-B.tex)
- [PDF](Papers/Paper-B.pdf)

Research paper B consolidates the mathematical foundations for causal experience validation, stationary-policy skill transfer, and bounded-memory knowledge stability. It states the proof-assistant boundaries, finite-check scope, and unresolved architectural and empirical obligations explicitly. No novelty or production-system claim is made.


## Phase 09 — Formal Verification and Mathematical Audit

- [Mathematical foundations](phase-09/FOUNDATIONS.md)
- [Result register](phase-09/RESULT-REGISTER.md)
- [Targeted literature review](phase-09/LITERATURE-REVIEW.md)
- [Novelty and scope assessment](phase-09/NOVELTY-ASSESSMENT.md)
- [Lean 4 formal-verification scope](phase-09/LEAN-FORMAL-VERIFICATION.md)
- [Execution log](phase-09/EXECUTION-LOG.md)
- [Phase status](phase-09/PHASE-09-STATUS.md)
- [Standalone Lean 4 project](phase-09/verification/lean/)
- [Python exact-rational checks](phase-09/verification/python/phase09_audit_checks.py)
- [SageMath exact-rational checks](phase-09/verification/sage/phase09_audit_checks.sage)
- [Paper D source](Papers/Paper-D.tex)

Phase 09 formalizes a five-obligation audit contract, conditional soundness and completeness, finite union-bound aggregation of declared per-check error estimates, and an impossibility boundary for deterministic finite-transcript behavioral auditors. It does not validate deployed evidence, prove production lineage completeness, or turn behavioral parity into proof of internal erasure. Lean 4, Python, and SageMath CI passed in run 53137634192; Paper D PDF build passed in run 53137355865. Independent mathematical review and Phase 07/08 plus Phase 04–06 sequential sign-off remain acceptance gates.


## Phase 10 — Computational Complexity and Mathematical Optimization

- [Mathematical foundations](phase-10/FOUNDATIONS.md)
- [Result register](phase-10/RESULT-REGISTER.md)
- [Targeted literature review](phase-10/LITERATURE-REVIEW.md)
- [Novelty and scope assessment](phase-10/NOVELTY-ASSESSMENT.md)
- [Lean 4 formal-verification scope](phase-10/LEAN-FORMAL-VERIFICATION.md)
- [Execution log](phase-10/EXECUTION-LOG.md)
- [Phase status](phase-10/PHASE-10-STATUS.md)
- [Standalone Lean 4 project](phase-10/verification/lean/)
- [Python exact-arithmetic checks](phase-10/verification/python/phase10_complexity_checks.py)
- [SageMath exact-arithmetic checks](phase-10/verification/sage/phase10_complexity_checks.sage)
- [Paper E source](Papers/Paper-E.tex)

Phase 10 derives an explicit affected-region upper bound and strict conditions for beating full retraining, plus lower-bound regimes where dense affected closures or full-graph discovery prevent a cost advantage. It accounts for checkpoints, retained state, concurrent requests, assurance strength, and index overhead. These are conditional results in a declared cost model, not measured performance or claims about a deployed RAIA index. Lean 4, Python, and SageMath CI passed in run 53137748370; Paper E PDF build passed in run 53137388904. Independent mathematical review and Phase 07–09 plus Phase 04–06 sequential sign-off remain acceptance gates.
