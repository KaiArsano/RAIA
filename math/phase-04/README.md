# Phase 04 — Causal Attribution and Experience Validation

**Programme:** RAIA · **Phase:** 04 of 11

**Disposition:** Conditional mathematical package. This pull request contains Phase 04 only and is independent of the Phase 05–06 work in PR #11.

## Roadmap result

The phase distinguishes observational association from intervention-based causation, formalises causal-lesson evidence, and establishes when observational data alone cannot identify an intervention effect. It also specifies when evidence must remain inconclusive or be rejected.

## Package map

- [Mathematical foundations](FOUNDATIONS.md)
- [Extended results](EXTENDED-RESULTS.md)
- [Result register](RESULT-REGISTER.md)
- [Independent verification](INDEPENDENT-VERIFICATION.md)
- [Lean verification scope](LEAN-FORMAL-VERIFICATION.md)
- [Evidence-unit and calibration protocol](EVIDENCE-UNIT-AND-CALIBRATION-PROTOCOL.md)
- [Phase status](PHASE-04-STATUS.md)
- [Execution log](EXECUTION-LOG.md)
- [Literature review](LITERATURE-REVIEW.md)
- [Novelty assessment](NOVELTY-ASSESSMENT.md)
- [Standalone paper](../Papers/Phase-04-Causal-Attribution.tex)
- Python and SageMath exact-rational fixtures are run by the dedicated Phase 04 workflow; verify their current exact-head status before treating them as passed.
- Lean modules: Phase04, Phase04Superpopulation, Phase04Assurance, and Phase04KernelBridge.

## Acceptance boundary

All guarantees are conditional on stated SCM-class, sampling, test-family, propensity, calibration, and evidence-unit assumptions. A provenance identifier is not proof of an independent sample. The Lean root-set lemma deduplicates derivative artifacts that reuse a root; it does not prove independence between distinct roots. A population-average effect is not an individual episode explanation. The one-step kernel bridge retains the same unit through an identity kernel before drawing its assignment. The confidence procedures do not discover a correct causal graph or hidden-confounding bound from observational data alone.

Phase 04 does not implement a RAIA runtime, train a model, process real-user records, or claim production causal validation.
