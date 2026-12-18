# Phase 04 — Result Register

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D04-01 | Finite acyclic SCM and intervention semantics | Defined | Exogenous variables may be dependent; intervention replaces one structural assignment |
| D04-02 | Observational law versus interventional law | Defined | They need not agree |
| D04-03 | Potential outcomes, SATE, and individual effects | Defined | Only the realised potential outcome is observed for a unit |
| A04-01 | Consistency, no interference, no multiple treatment versions | Assumptions stated | Substantive assumptions; not inferred from logs |
| A04-02 | Conditional exchangeability and positivity | Assumptions stated | Needed for the observational adjustment formula |
| P04-01 | Observational adjustment identifies the average potential outcome under consistency, exchangeability, and positivity | Proved on paper | Standard g-formula; estimator and finite-sample uncertainty are separate |
| C04-01 | Confounding fixture with positive observed association and zero causal effect | Counterexample established | Exact finite rational fixture |
| P04-02 | Two observationally equivalent SCMs with different ATEs | Proved on paper; Lean source formalizes finite construction | Shows non-identifiability without restrictions |
| P04-03 | No estimator based only on observational samples is universally consistent over the unrestricted pair of SCMs | Proved on paper | Follows from equality of sampling laws and unequal targets |
| P04-04 | Horvitz–Thompson score is design-unbiased for each unit's potential-outcome contrast | Proved on paper; algebraic Lean lemma supplied | Known independent Bernoulli assignment probabilities |
| P04-05 | One-sided Hoeffding lower confidence bound for the finite-population SATE | Proved on paper | Fixed potential outcomes in [0,1], independent Bernoulli assignments, known propensities bounded away from 0 and 1, consistency, no interference |
| P04-06 | Bonferroni family-wise false-acceptance bound for pre-specified finite lesson family | Proved on paper | Marginal validity of every lesson bound; no cross-lesson independence needed |
| P04-07 | Posterior odds are unchanged by observational data when two candidate SCMs induce the same observational law | Proved on paper; Lean algebra lemma and exact finite fixture supplied | Relative posterior odds between observationally equivalent models remain the prior odds |
| P04-08 | Coverage-valid causal-model sets yield threshold-safe positive acceptance and negative rejection with abstention otherwise | Proved on paper only; not Lean-formalized | Conditional on a nonempty confidence/model set with valid (1-\alpha) coverage and measurable lower/upper endpoints; construction for general observational SCMs remains open |
| D04-04 | Typed causal lesson record and validation statuses | Defined | Association, identification, partial identification, statistical support, rejection, and abstention separated |
| D04-05 | Bayesian posterior and frequentist hypothesis-testing interpretations | Defined | A posterior threshold is not a frequentist error guarantee; non-rejection is not acceptance of the null |
| R04-01 | Unified validation under uncertain graphs, partial identification, adaptive lesson selection, and dependent provenance | Restricted; the broad combined result remains open | P04-09 through P04-16 establish separate finite/countable-test, calibrated-approximation, and predictable-randomization subresults under their own assumptions. They do not jointly solve graph misspecification, uncalibrated hidden confounding, data-adaptive test/lesson selection, dependence from shared provenance roots, unknown propensities, or interference. |
| N04-01 | Novelty claim for the coverage-set decision rule or fixed-design confidence bound | Not claimed | The set-inclusion rule is a conditional decision principle; the randomized bound uses standard HT, Hoeffding, and union-bound ingredients; valid confidence-set construction for general observational SCMs remains open |

## Counterexamples and boundaries

- The observed association can be nonzero when the causal effect is zero.
- Two SCMs can induce the same observational joint distribution while having different intervention effects.
- A population-average causal effect does not reveal both potential outcomes for an individual episode.
- A confidence interval conditional on a graph or exchangeability assumption does not validate that graph or assumption.
- A provenance artifact identifier is not necessarily an independent randomised unit.
- Statistical significance does not imply practical importance; thresholds must be predeclared.

## Phase 04-only acceptance boundary

The Phase 04 mathematical package is conditionally complete under its stated model-class, independent-unit, sampling, pre-registration, calibration, and randomized-design assumptions. The separate pull request contains Phase 04 only. Machine-checked scope is enumerated in LEAN-FORMAL-VERIFICATION.md. The general sequential sampling-model-to-filtration bridge, general adjustment/g-formula proof, method-of-types coverage, calibration validity, arbitrary cluster dependence, and individual counterfactual identification remain open; none is represented as machine-proved or empirically established.
