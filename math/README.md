# RAIA Mathematical Research

This directory contains the mathematical research record for the Revocable AI Architecture (RAIA). Work follows the theory-first sequence in [the mathematical roadmap](../docs/Plan/Math-Plan.md) and [the research workflow](../docs/Plan/Workflow.md).

## Research sequence

The programme has twelve sequential mathematical phases:

| Phase | Subject | Status |
|---|---|---|
| 00 | Mathematical universe and formal preliminaries | Complete — foundational deliverable and CI checks verified |
| 01 | Modular intelligence and mathematical separability | Not started |
| 02 | Data provenance and dependency mathematics | Not started |
| 03 | Mathematical representation of experience | Not started |
| 04 | Causal attribution and experience validation | Not started |
| 05 | Skill formation and cross-task generalization | Not started |
| 06 | Continual learning and knowledge stability | Not started |
| 07 | Selective forgetting and mathematical unlearning | Not started |
| 08 | Revocation, replacement and compositionality | Not started |
| 09 | Formal verification and mathematical audit | Not started |
| 10 | Computational complexity and mathematical optimization | Not started |
| 11 | Unified RAIA mathematical theory | Not started |

## Phase 00 contents

- [Mathematical foundations](phase-00/FOUNDATIONS.md): definitions, notation, spaces, assumptions and mathematical conventions.
- [Result register](phase-00/RESULT-REGISTER.md): definitions, proved elementary results, computational checks, conjectures and open problems.
- [Execution log](phase-00/EXECUTION-LOG.md): work performed, successful checks, failures, limitations and dead ends.
- [Completion report](phase-00/PHASE-00-COMPLETION.md): the Phase 00 acceptance checklist and its explicit completion boundary.
- [Lean 4 formal checks](phase-00/verification/lean/): small machine-checked foundational lemmas. These are formal verification artifacts, not a software implementation of RAIA.
- [Python checks](phase-00/verification/python/): exact-arithmetic sanity checks.
- [SageMath checks](phase-00/verification/sage/): independent exact-arithmetic and matrix checks.
- [GitHub Actions workflow](../.github/workflows/phase-00-verification.yml): reproducible checks for the three verification tools.

## Research integrity

A computation is not a proof of a general theorem. A Lean-checked lemma establishes only the statement actually formalized under its encoded assumptions. A candidate contribution is not called novel until it has been compared with relevant literature and independently reviewed.

The status of each result is explicit. Failed or inconclusive checks are retained in the execution log rather than silently removed. Later phases must not be marked complete while their mathematical dependencies remain unresolved.