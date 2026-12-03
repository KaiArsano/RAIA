# Phase 01 — Result Register

**Status:** Initial definitions and conditional results drafted; sign-off pending.

## Definitions

| ID | Definition | Status | Limitation |
|---|---|---|---|
| D01-01 | Product parameter decomposition \(\Theta_c\times\prod_i\Theta_i\) | Defined | Does not imply independence |
| D01-02 | Task-indexed domains \(X_j\subseteq X\) | Defined | Domains may overlap |
| D01-03 | Deterministic output map and stochastic output kernel | Defined | Output metric/measure must be declared |
| D01-04 | Coordinate-local module intervention | Defined | Only controls stored coordinates |
| D01-05 | Deterministic and distributional interference measures | Defined | Depend on declared domains and metrics |
| D01-06 | Exact and approximate behavioral non-interference | Defined | Not established for a RAIA architecture |
| D01-07 | Computational dependency separation via output-ancestor relation | Defined | Requires complete computation boundary |

## Proved or derived conditional results

| ID | Statement | Status | Evidence / limitation |
|---|---|---|---|
| P01-01 | Replacing one module coordinate preserves the shared coordinate and every other module coordinate | Lean formalized | Coordinate/update locality only |
| P01-02 | Finite multi-module changes have output effect bounded by the sum of coordinate-wise Lipschitz bounds | Proved in FOUNDATIONS.md | Assumes uniform coordinate-Lipschitz bounds and a metric output space |
| P01-03 | Negative task-gradient inner product gives an adverse first-order effect; a smoothness condition gives a sufficient finite-step increase condition | Derived in FOUNDATIONS.md | Optimization diagnostic, not a full behavioral metric |

## Counterexamples

| ID | Counterexample | Conclusion |
|---|---|---|
| X01-01 | \(f(x;\theta_1,\theta_2)=\theta_1+\theta_2\) | Disjoint coordinates do not imply behavioral isolation |
| X01-02 | A changed module affects a shared router | Module-body isolation does not cover routing paths |
| X01-03 | A changed shared encoder feeds every adapter | Adapter separation does not isolate shared representation effects |

## Candidate research contribution

**C01-1 — Separability–interference characterization.** Seek sufficient and possibly necessary conditions for local updates to bound out-of-domain behavior while accounting for shared state, routing, and aggregation.

**Status:** Open; not proved; novelty not checked.

## Open problems

- O01-01: State the complete set of mutable system components that belong to an intervention.
- O01-02: Determine useful task-domain definitions when domains overlap.
- O01-03: Establish computable or certifiable interference bounds for stochastic outputs.
- O01-04: Characterize when exact non-interference is impossible.
- O01-05: Compare the candidate system-level theorem against modular-network and multi-task optimization literature.

No Phase 01 result is marked novel or independently reviewed.
