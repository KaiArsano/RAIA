# Phase 04 — Candidate Novelty Assessment

**Assessment date:** 2026-12-11  
**Candidate:** Confidence-controlled causal lesson validation  
**Decision:** Valid restricted theorem; novelty not established; no novelty claim.

## 1. Candidate statement

For a pre-specified finite family of average causal lesson claims in finite populations, if each claim is evaluated using independent Bernoulli randomisation with known propensities bounded away from zero and one, fixed potential outcomes in \([0,1]\), consistency, and no interference, then a one-sided Hoeffding lower confidence bound followed by a Bonferroni error allocation controls the probability of accepting any claim whose true average effect is at or below its predeclared threshold.

This is precisely Corollary 7.4 in FOUNDATIONS.md.

## 2. Why it is not claimed as novel

The proof uses a standard inverse-probability-weighted design-unbiased score, Hoeffding's inequality, and the union bound. In addition, the higher-level idea of an auditable causal certificate with an identification argument, one-sided lower confidence bound, provenance, risk limits, and abstention has direct prior art in CIVeX (Rovai, 2026). The current formulation narrows the claim to average effects in a finite randomized population; it does not establish a new general causal inference principle.

The counterfactual credit-assignment literature also predates RAIA's current Phase 04 framing, notably Mesnard et al. (ICML 2021), which separates action influence from external factors and subsequent actions.

## 3. Potential differentiation is not a result

The distinction between accepting a causal lesson into persistent memory and authorising a state-changing action is a useful systems distinction. It is not, by itself, a theorem-level contribution. A new result would need a nontrivial mathematical property that does not reduce to an existing causal certificate, standard confidence sequence, multiple-testing adjustment, or product construction.

One open direction is a joint guarantee over uncertain causal graphs and evidence-lineage dependence. Such a theorem would need:
- a formal class of plausible SCMs or graphs;
- an identified or partially identified target for each model;
- an explicit model-selection or robust acceptance rule;
- a sampling model that accounts for shared provenance roots;
- a valid bound on the probability of accepting a false causal claim;
- counterexamples showing why the assumptions cannot be weakened.

None of these ingredients has been combined into a proved new result in this phase.

## 4. Decision

The mathematical result is retained as P04-05/P04-06 and marked not claimed novel. The general graph-uncertainty/provenance/adaptive-selection problem is R04-01 — Open. No priority or novelty assertion is made.


## 2026-12-14 extension novelty disposition

No novelty or priority claim is made for the finite-alphabet method-of-types inequality, summable alpha allocation, martingale Hoeffding–Azuma confidence sequence, or covered-set decision implication. These combine standard concentration and set-inclusion arguments. The RAIA-specific typed lesson key, finite candidate-SCM interface, and stated provenance/validation boundary are application formalizations, not a theorem-priority claim. The broad misspecification/adaptive-observational problem remains open.


## Final Phase 04 novelty-risk disposition — 14 December 2026

- The finite-alphabet method-of-types region is standard concentration.
- The bounded-moment region for an arbitrary measurable observation space is a finite-test Hoeffding/union-bound specialization; it is not a uniform empirical-process result over an unrestricted test class.
- The contamination/model-approximation interval is a direct triangle-inequality corollary under externally calibrated discrepancies.
- The SATE and superpopulation ATE sequences are bounded martingale Hoeffding–Azuma specializations with summable error spending.
- The explicit SCM counterexample illustrates a standard non-identifiability principle.
- No Phase 04 theorem is claimed as novel or priority-establishing. Uncalibrated hidden-confounding sensitivity is unsupported; it cannot be filled by notation alone.
