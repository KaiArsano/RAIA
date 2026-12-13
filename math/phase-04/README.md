# Phase 04 — Causal Attribution and Experience Validation

**Programme:** RAIA · **Phase:** 04 of 11 · **Status:** Independent mathematical audit passed; the dedicated Phase 04 Python, SageMath, and Lean targets passed on the final PR head. PR #6 was merged on 13 December 2026.

Phase 04 extends the typed experience model from Phase 03 by formalising when an observed action can be credited with an outcome. Its governing distinction is:

\[
P(Y\mid A=a) \quad\neq\quad P(Y\mid \operatorname{do}(A=a))
\]

in general. Association is a property of the observed distribution. A causal effect is defined relative to a structural model or potential-outcome estimand and requires identification assumptions or intervention data.

## Required result

A mathematical theory of causal attribution and evidence-based experience acceptance, including:

- structural causal models and intervention semantics;
- potential outcomes and counterfactual quantities;
- confounding, adjustment, positivity, consistency, and identifiability;
- explicit non-identifiability counterexamples;
- uncertainty bounds, statistical hypothesis tests, Bayesian model comparison, and an abstention rule;
- a typed causal-lesson record with assumptions, scope, provenance, and evidence status.

## Files

- [Foundations and theorem statements](FOUNDATIONS.md)
- [Result register](RESULT-REGISTER.md)
- [Literature review](LITERATURE-REVIEW.md)
- [Candidate novelty assessment](NOVELTY-ASSESSMENT.md)
- [Independent verification record](INDEPENDENT-VERIFICATION.md)
- [Lean 4 formal-verification scope](LEAN-FORMAL-VERIFICATION.md)
- [Execution log](EXECUTION-LOG.md)
- [Python exact-rational checks](verification/python/phase04_causal_validation.py)
- [SageMath exact-rational checks](verification/sage/phase04_causal_validation.sage)
- [Lean 4 source](../phase-00/verification/lean/RAIA/Phase04.lean)

## Independent verification

See [INDEPENDENT-VERIFICATION.md](INDEPENDENT-VERIFICATION.md) for the independent mathematical review, final merged PR metadata, dedicated CI evidence, and explicit machine-verification boundary.

## Acceptance boundary

The finite-sample confidence theorem below applies to a pre-specified finite population under independent Bernoulli randomisation, known assignment probabilities, bounded potential outcomes, consistency, and no interference. It does **not** certify causal claims from arbitrary observational logs, identify individual episode-level causes, or protect against an incorrect causal graph.

The candidate confidence-controlled lesson theorem is a restricted application of Hoeffding's inequality and the union bound. It is not claimed as novel. The broader objective remains to decide which lessons are identifiable, when a causal statement must remain provisional, and when the correct result is abstention.

No RAIA runtime, model training, real-user data processing, or practical AI experiment is part of this phase.
