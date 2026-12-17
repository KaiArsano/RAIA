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

## Acceptance disposition

The Phase 04 scope passed independent review and was merged through [PR #6](https://github.com/KaiArsano/RAIA/pull/6) on 13 December 2026. The final dedicated PR run [49068810275](https://github.com/KaiArsano/RAIA/actions/runs/49068810275) and push run [49068805138](https://github.com/KaiArsano/RAIA/actions/runs/49068805138) passed Python, SageMath, and the isolated Lean Phase 04 target on final PR head `11682b5a9acc2069d70f4f1e99e5672e7d46d4c7`. Machine-checking covers the finite observational-equivalence construction, the algebraic Horvitz–Thompson identity, and posterior-odds invariance. Python and SageMath check finite exact-rational examples and the 16-assignment fixture. The g-formula, Hoeffding confidence theorem, and union-bound family-wise guarantee remain paper proofs, not Lean theorems. See the independent verification report for the exact scope.


## Extension results added on the execution branch

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D04-06 | Typed causal experience tuple and exact lesson key | Defined in extended foundations | Context, intervention, estimand, horizon, outcome scale, and model version must match before evidence is pooled |
| P04-09 | Finite-alphabet method-of-types confidence set for a finite candidate SCM class; outer interval covers the partially identified set | Proved on paper | IID finite-alphabet observations; true SCM must belong to the declared class; method-of-types bound is not Lean-formalized |
| P04-10 | Anytime-valid predictable-randomization HT interval for the running SATE | Proved on paper | Potential outcomes predictable, known predictable propensities bounded away from 0 and 1, bounded outcomes, consistency, no interference; conditional Hoeffding–Azuma and alpha-spending are not Lean-formalized |
| P04-11 | Robust covered-set accept/reject soundness contracts | Lean-checked contract | Lean proves the decision consequence conditional on true-model membership and a universal set inequality; it does not construct or cover a statistical confidence set |

### Updated acceptance boundary

The two new statistical results close restricted subcases of partial identification and sequential randomized validation. Arbitrary measurable record spaces are covered only through fixed finite or countable bounded test families; a uniform guarantee over unrestricted uncountable/high-complexity test classes, adaptive test-class reuse, or data-driven candidate-class adequacy is not established. Candidate-class misspecification, unknown propensities, interference, and arbitrary adaptive observational logs remain open. The new Python and SageMath tests are finite exact fixtures only.


## Advanced results added on the execution branch

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D04-07 | Measurable causal-record space and pre-registered bounded test-function family | Defined | Tests are finite in number, measurable, and fixed before the evaluation sample |
| P04-12 | Bounded-moment confidence region for arbitrary measurable observation spaces and arbitrary declared SCM classes | Proved on paper | IID records; true SCM in the declared class; finite test family; not uniform over all measurable tests |
| P04-13 | Outer identified-set interval with contamination/model-approximation allowance | Proved on paper | Requires independently calibrated moment-contamination, model-moment, and estimand-approximation bounds |
| P04-14 | Anytime-valid HT confidence sequence for a fixed superpopulation ATE under context-adaptive predictable assignment | Corrected paper theorem; its generic conditional-MGF/filtration concentration chain and exact alpha spending are Lean-checked under explicit premises | Fresh IID units; pre-treatment context; known propensities in [eta,1-eta]; conditional randomization; bounded outcomes; consistency; no interference. The radius uses sqrt(c_eta^2+4), combining assignment-residual width c_eta and unit-effect width 2; c_eta alone is not a past-conditional range for W_i-tau_pop. The concrete design-to-filtration/MGF instantiation is not yet one end-to-end Lean theorem |
| P04-15 | Moment-region closure under observational equivalence and covered-model outer-interval inclusion | Lean-checked contract | Formalizes set logic conditional on moment equality and coverage membership; it does not prove Hoeffding coverage |
| N04-02 | Bounded-moment confidence region as a novelty claim | Not claimed | Direct finite-test Hoeffding/union-bound specialization; calibrated robust margins are assumptions, not learned automatically |

### Updated acceptance boundary

Phase 04's conditional package now includes arbitrary measurable observations via a pre-registered finite bounded test family, in addition to finite-alphabet method-of-types coverage and predictable-randomization SATE/superpopulation intervals. Remaining boundaries are unrestricted test classes, uncalibrated model misspecification/hidden confounding, misspecified graphs, unknown propensities, interference, and observational identification without sufficient assumptions.


## Countable-test extension

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| P04-16 | Anytime-valid bounded-moment confidence region for a countable pre-registered measurable test family | Proved on paper | IID records, true SCM in the declared class, countable fixed tests with positive weights summing to one; the radius grows for low-weight tests; not a uniform VC/pseudodimension result |
| N04-03 | Countable-test coverage as a novelty claim | Not claimed | Countable union bound with weighted alpha allocation; no uncountable empirical-process guarantee |


### P04-14 Lean supplement status

The separate module `RAIA.Phase04Superpopulation` proves the generic bounded-variable and conditional-kernel MGF lemmas, the residual/unit-effect proxy composition without an independence premise, the finite-look sub-Gaussian tail inequality, the empirical-mean radius inversion, countable union coverage, and the exact telescoping allocation (\alpha/[(n+1)(n+2)]) at look (n+1). These declarations are valid under their explicit MGF, adaptedness, measurability and filtration premises. They do not by themselves certify that every premise follows from an arbitrary data source or from the full causal sampling model.
