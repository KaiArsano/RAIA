# Phase 04 — Status and acceptance

**Status: CONDITIONAL MATHEMATICAL PACKAGE; Phase 04-only review.**

The roadmap obligations are to distinguish observational association from intervention-based causation; define causal lesson evidence and its acceptance state; establish observational non-identifiability; state confidence-controlled claims under declared sampling assumptions; and abstain when evidence, identification, or uncertainty is insufficient.

The mathematical package addresses these requirements with SCM/intervention semantics, potential outcomes and adjustment identification, confounding and observational-equivalence counterexamples, Bayesian model comparison, finite/countable bounded-moment confidence regions, fixed-design and predictable-randomization HT results, calibrated approximation margins, and accept/reject/abstain rules.

## Formal verification status

Lean includes the finite SCM non-identifiability and algebraic results; covered-set decision contracts; generic Hoeffding/MGF and filtration concentration results for the corrected superpopulation decomposition; family-wise false-acceptance logic; calibrated interval expansion; source-root deduplication; an individual-counterfactual non-identifiability example; and a one-step context-adaptive kernel MGF bridge. The bridge now pairs the sampled unit with an assignment-only kernel through an identity kernel, and proves the retained coordinate equals the assignment input almost surely. It no longer allows the residual to be evaluated against a separately sampled unit.

The one-step bridge is not the complete infinite sequential sampling-model bridge. The source-root lemma only deduplicates repeated artifacts that point to the same declared root; it does not infer independence between distinct roots. Deriving the actual fresh-IID/context-adaptive process, filtration, and every conditional-kernel premise into one end-to-end coverage theorem remains open. The general adjustment/g-formula theorem, method-of-types coverage, and scientific assumptions remain paper-level. The Phase 04 package must not be described as fully Lean-verified.

## Scientific and statistical boundaries

Concentration bounds apply to independent randomized/sampled source units or the declared conditional-randomization design. Derived artifacts do not add sample size. No arbitrary cluster-robust estimator is supplied. Calibration margins must be independently justified. The work does not discover hidden-confounding bounds or graph correctness. Population-average effects do not identify individual episode counterfactuals. Uncountable adaptive test classes, unknown propensities, and arbitrary interference are outside scope.

## Completion decision

The Phase 04 mathematical package is conditionally complete for its stated assumptions and estimands. The formalization and empirical-use obligations above remain open and are not hidden by an unqualified completion label. This pull request is Phase 04 only.
