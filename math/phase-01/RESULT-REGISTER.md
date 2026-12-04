# Phase 01 — Result Register

**Status:** Mathematical foundation and conditional guarantees complete; broader architecture theorem remains open.

## Definitions

| ID | Definition | Status | Limitation |
|---|---|---|---|
| D01-01 | Product parameter decomposition \(\Theta_c\times\prod_i\Theta_i\) | Defined | Does not imply independence |
| D01-02 | Task-indexed domains \(X_j\subseteq X\) | Defined | Domains may overlap |
| D01-03 | Deterministic output maps and stochastic output kernels | Defined | Comparison metric/measure must be declared |
| D01-04 | Coordinate-local module intervention | Defined | Controls stored coordinates only |
| D01-05 | Deterministic and distributional interference measures | Defined | Depend on declared domains and metrics |
| D01-06 | Exact and approximate behavioral non-interference | Defined | Not asserted for arbitrary architectures |
| D01-07 | Computational dependency separation via output-ancestor relation | Defined | Requires a complete computation boundary |
| D01-08 | Pure expression semantics and syntactic module dependency predicate | Defined | All mutable reads must be explicit |

## Proved or derived conditional results

| ID | Statement | Status | Evidence / limitation |
|---|---|---|---|
| P01-01 | Replacing one module coordinate preserves the shared coordinate and every other module coordinate | Proved in Lean 4 | Property of the defined update operation |
| P01-02 | Finite multi-module changes have output effect bounded by the sum of coordinate-wise Lipschitz bounds | Proved in FOUNDATIONS.md | Uniform coordinate-Lipschitz assumptions and fixed shared core |
| P01-03 | Negative task-gradient inner product gives an adverse first-order effect; a smoothness condition gives a sufficient finite-step increase condition | Derived in FOUNDATIONS.md | Requires \(\eta>0\), \(\beta\ge0\), and the stated smoothness bound |
| P01-04 | A pure deterministic expression that does not read module \(i\) is invariant under an intervention on \(i\) | Proved in Lean 4 | Explicit pure expression semantics; hidden dependencies are outside scope |
| P01-05 | A simultaneous shared-core and finite-module change is bounded by a shared-coordinate term plus module-coordinate terms | Proved in FOUNDATIONS.md | Requires uniform shared and module coordinate Lipschitz bounds |
| P01-06 | Single-layer feed-forward weight sensitivity includes the activation factor at the changed layer | Derived in FOUNDATIONS.md and detailed in the audit-informed paper | Requires unchanged downstream layers, activation Lipschitz constants, and a bounded feature supremum for a uniform certificate |

## Counterexamples

| ID | Counterexample | Conclusion |
|---|---|---|
| X01-01 | \(f(x;\theta_1,\theta_2)=\theta_1+\theta_2\) | Disjoint coordinates do not imply behavioral isolation |
| X01-02 | A changed module affects a shared router | Module-body isolation does not cover routing paths |
| X01-03 | A changed shared encoder feeds every adapter | Adapter separation does not isolate shared representation effects |

## Candidate research contribution

**C01-1 — Separability–interference characterization.** Seek a system-level theorem linking local module updates to bounded out-of-domain behavior while accounting for shared state, routing, and aggregation.

**Status:** Open; not proved; novelty not checked. This candidate is broader than the foundational results established here.

## Resolved open questions

| ID | Resolution | Boundary |
|---|---|---|
| O01-01 | Mutable state is the finite-horizon output-ancestor slice | Relative to declared system boundary |
| O01-02 | Overlapping domains use task/input/policy contexts | Defined |
| O01-03 | Capability retention uses task loss and evaluation distribution | Requires measured tolerance |
| O01-04 | Corrected feed-forward certificate includes the changed-layer factor \\(s_i\\), downstream operator/activation factors, and bounded features | Targeted final-layer and non-final-layer regression cases; concrete constants still require architecture instantiation |
| O01-05 | Stochastic routing uses Markov-kernel TV perturbation recurrence | Requires kernel bounds |
| O01-06 | Exact non-interference is fibre-wise output invariance | Characterized in Lean |
| O01-07 | Numerical constants are calculated after architecture specification | Deferred validation |
| O01-08 | Broad novelty claim withdrawn after literature comparison | No novelty claim |

Detailed statements and assumptions: [Phase 01–02 Open-Problem Resolution Dossier](../phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md).

**C01-1 disposition:** withdrawn as a novelty claim in its current broad form; retained as a possible architecture-integration objective. The Phase 01 register is closed at mathematical/specification scope.