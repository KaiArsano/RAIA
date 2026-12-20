# Phase 04 — Evidence-unit, dependence, calibration, and abstention protocol

**Purpose.** This protocol defines the admissible evidence unit and external assumptions needed before Phase 04 confidence statements can validate a causal lesson. It is a mathematical research protocol, not a deployed data-collection implementation.

## 1. The statistical unit is not the artifact

The unit of analysis is the unit to which the action/intervention was independently randomized or sampled under the declared design.

Each persisted artifact must retain:
- a stable artifact identifier;
- the identifier of the source experimental/sampling unit;
- the randomization or sampling cluster identifier, where applicable;
- parent/derivation identifiers;
- the design, model, outcome, and analysis versions.

A copied record, replay, embedding, summary, export, cache entry, or derivative memory inherits the same source-unit/cluster identity. Creating another artifact does not create another independent observation. The effective sample count is the number of independent source units or independently randomized clusters represented in the analysis, not the number of derived artifacts.

If treatment was randomized by cluster, the cluster is the randomization unit. The present Phase 04 concentration theorems do not provide a cluster-robust estimator for arbitrary within-cluster dependence. In that case, either reduce the analysis to one pre-specified cluster-level outcome per independent cluster under a justified cluster-level design, or do not use the independent-unit theorem. A dependence model and a matching inference theorem are required before reusing within-cluster observations as multiple units.

If source-unit identity, cluster membership, or independence cannot be established, the validation procedure must abstain.

## 2. Discovery and validation samples

The target population, sampling unit, intervention versions, outcome definition, estimand, candidate model class, identifying assumptions, test functions, lesson family, error allocation, practical threshold, and look schedule must be fixed before validation outcomes are examined.

Data used to discover a hypothesis, choose the test family, tune a model, or select a lesson are not silently reused as independent validation data. Use a separate holdout or a valid pre-registered countable error allocation. Arbitrary post-hoc test creation, unbudgeted lesson creation, or repeated inspection with a fixed-time interval is outside the theorem scope and requires abstention or a separately proved adaptive-inference method.

## 3. External calibration of approximation margins

The parameters epsilon_obs, delta_model, delta_total and kappa_model have distinct meanings:
- epsilon_obs bounds validation-record to target-observational-law discrepancy on the declared test family;
- delta_model bounds target-observational-law to representative-model discrepancy, if these are separately bounded;
- delta_total directly bounds validation-record to representative-model discrepancy; do not add epsilon_obs again when delta_total already bounds the full difference;
- kappa_model bounds representative-model to target-scientific-estimand discrepancy.

For an exact target representative, the moment allowance is epsilon_obs. For an approximate representative with separately justified links, it is epsilon_obs + delta_model. For a directly calibrated total discrepancy, it is delta_total. kappa_model expands the estimand endpoints, not the moment radius.

Every numeric margin needs a calibration record containing definition, source provenance, population/scope, method, uncertainty, version, reviewer, and expiry/revalidation trigger. Calibration evidence must be independent of validation outcomes or its dependence must be handled by another theorem. A graph-correctness or hidden-confounding assumption is not made true by assigning it a numeric confidence interval.

If no scientifically defensible calibration is available, do not make a robust positive/negative causal acceptance; retain association-only/partially-identified status or abstain.

## 4. Causal-graph and identification gate

A confidence interval is conditional on its identification model. Provenance does not prove exchangeability, positivity, graph correctness, or absence of hidden common causes. Record the source and rationale for each identifying assumption. If the graph/model class is uncertain, include a justified plausible class and report its identified set, or abstain. Do not describe a conditional-on-graph interval as a guarantee against graph misspecification.

## 5. Decision protocol

Given a valid interval [L,U] and pre-registered threshold lambda:
- accept only when L > lambda;
- reject only when U < lambda;
- abstain when L <= lambda <= U;
- abstain whenever identification assumptions, evidence-unit independence, calibration, positivity, provenance, pre-registration, or the confidence procedure cannot be justified.

A failure to reject is not evidence that the null is true. A large observational association is not a causal conclusion.

## 6. Individual episode explanations

SATE/ATE statements concern population averages. They do not reveal both potential outcomes for one episode. A causal lesson may be recorded at a declared population/estimand level, but it must not be presented as a verified explanation of why a particular episode succeeded or failed. Individual counterfactual attribution remains unidentified without additional assumptions/data and a separate theorem. For a single episode, use not-identified/abstain unless those extra requirements are met.

## 7. Scope

The finite-sample randomization results require their stated bounded-outcome and known-propensity assumptions. IID observational/moment results require a pre-registered finite/countable test family and a true candidate model in the declared class. Unknown propensities, arbitrary interference, arbitrary dependent roots, uncountable data-adaptive test families, and unrestricted observational identification remain open.
