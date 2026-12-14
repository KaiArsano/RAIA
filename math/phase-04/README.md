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

## Programme-level acceptance boundary

The dedicated mathematical package passed independent review and its named
Python, SageMath, and Lean targets passed. This acceptance is **scope-limited**:
the original roadmap-level required result is only **partially met**. The
current package establishes causal semantics, identification under
consistency/exchangeability/positivity, a non-identifiability counterexample,
and a fixed-family finite-population randomized-design confidence result.
The paper additionally proves a threshold-safe positive-acceptance and
negative-rejection rule conditional on a valid confidence/model set. It does
not construct such a set for arbitrary observational SCMs. A general
confidence-controlled theory for arbitrary observational logs, adaptive
lesson selection, sequential stopping, unknown assignment propensities, and
graph misspecification remains open. The phase package
status must not be read as closing those broader research questions.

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

The paper contains a generic coverage-set decision theorem and a concrete fixed-design Hoeffding/union-bound result. The former assumes a nonempty confidence/model set with valid coverage and does not construct such a set for arbitrary observational SCMs; the latter assumes independent Bernoulli randomisation of a pre-specified finite population. Neither is claimed as novel. The broader objective remains to establish valid causal-model confidence sets under realistic confounding, intervention, noise, adaptive-selection, and dependent-data conditions.

No RAIA runtime, model training, real-user data processing, or practical AI experiment is part of this phase.


## 2026-12-14 restricted extensions

The extension branch adds partial-identification and anytime-valid results in EXTENDED-RESULTS.md. These cover finite-alphabet IID candidate-SCM confidence sets and predictable randomized HT confidence sequences under bounded outcomes, known propensities, and no interference. The Lean extension formalizes only covered-set threshold-decision soundness; it does not formalize the statistical coverage theorems. The full Phase 04 programme-level target remains partially met.


## Advanced conditional results (2026-12-14)

The phase now includes arbitrary-measurable-space bounded-moment confidence regions for a finite pre-registered test family, an outer confidence interval for the observationally identified set, calibrated contamination/model-approximation margins, and an anytime-valid superpopulation ATE sequence under predictable randomization. See EXTENDED-RESULTS.md and PHASE-04-STATUS.md. The Lean module checks only moment-set closure and covered-set interval logic; it does not formalize statistical coverage. The package is complete at its declared conditional assumptions; unrestricted causal identification remains impossible without additional assumptions.
