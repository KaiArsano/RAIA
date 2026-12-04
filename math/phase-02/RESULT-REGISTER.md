# Phase 02 — Result Register

**Status:** Graph-level mathematical foundation and conditional closure guarantees complete; real-world capture validation remains open.

## Definitions

| ID | Definition | Status | Limitation |
|---|---|---|---|
| D02-01 | Artifact set \(V\), activity set \(A\), and derivation hyperedges | Defined | System boundary must be declared |
| D02-02 | Finite, nonempty-input directed hyperedge \(I_e\to o_e\) | Defined | Empty-input generation is represented as a source artifact |
| D02-03 | Direct potential-dependency relation \(u\to_G v\) | Defined | Depends on justified edge semantics |
| D02-04 | Reflexive-transitive reachability \(\to_G^\ast\) | Defined | Registered graph only |
| D02-05 | Revocation inspection closure \(\operatorname{Cl}_G(F)\) | Defined | Inspection boundary, not deletion set |
| D02-06 | Edge soundness and coverage completeness | Defined | Require an independently specified actual dependency relation |

## Proved results

| ID | Statement | Status | Evidence / limitation |
|---|---|---|---|
| P02-01 | The reachability closure contains \(F\), is forward closed, and is contained in every forward-closed superset of \(F\) | Proved in Lean 4 | Relative to the registered relation |
| P02-02 | The finite iterative closure stabilizes after at most \(|V|-|F|\) strict additions | Proved in FOUNDATIONS.md | Finite \(V\), \(F\subseteq V\), monotone OR propagation |
| P02-03 | Closure is monotone in its source predicate and idempotent | Proved in Lean 4 | Relative to the registered relation |
| P02-04 | Direct-edge soundness implies registered closure is contained in actual closure | Proved in Lean 4 | Every registered edge must be an actual dependency |
| P02-05 | Direct-edge coverage completeness implies actual closure is contained in registered closure | Proved in Lean 4 | Every actual in-scope direct dependency must be registered |
| P02-06 | Equality of direct registered and actual dependency relations implies equality of their closures | Proved in Lean 4 | Conditional theorem; does not establish capture completeness |

The closure results are standard reachability mathematics and are not claimed as novel.

## Computational checks

Python and SageMath independently exhaust all 256 source subsets over the eight-artifact fixture. They check forward closure, idempotence, monotonicity over all 6,561 nested source-set pairs, the finite strict-round bound, a relation-based worklist cross-check, and minimality against every forward-closed superset for each source subset. Both also check the effect of an omitted actual edge and a spurious registered edge. The fixture is synthetic and finite.

## Candidate contribution

**C02-1 — Cross-layer revocation coverage.** Characterize conditions under which provenance capture across data, parameters, optimizer state, memory, skills, indexes, caches, checkpoints, and deployments is sound and coverage-complete, and determine when its least dependency closure provides a sufficient inspection boundary.

**Status:** Open; no novelty claim.

## Resolved open questions

| ID | Resolution | Boundary |
|---|---|---|
| O02-01 | Derivation evidence distinguished from mere usage/generation | Defined typed edge contract |
| O02-02 | Shared-parameter training represented by per-step multi-input hyperedges | Does not infer exact per-record influence |
| O02-03 | Randomness, optimizer, scheduler, and checkpoint lineage specified | Opaque entropy must be marked |
| O02-04 | Versioned artifact/activity and replica/deployment schema specified | Provider traces must be available |
| O02-05 | Incomplete traces bounded by lower/upper possible-dependency closures | Requires sound finite upper envelope |
| O02-06 | Conservative closure is cost-minimal under nonnegative additive review costs | Stated cost model |
| O02-07 | Cycles and non-derivational relations handled by versioning and typed traversal policy | Genuine feedback cycles remain allowed |
| O02-08 | External services/caches/replicas handled through traceable or opaque boundary nodes | No completeness claim across opaque nodes |
| O02-09 | Closure equality proved conditionally; broad C02-1 novelty claim withdrawn | Soundness + coverage hypotheses |
| O02-10 | DAG sensitivity theorem established; cyclic fixed-point residual estimate clarified | DAG: local residual/Lipschitz assumptions; cycle: complete metric space, self-map, contraction q<1, and residual d(x,F(x))<=rho; map-comparison variant needs a uniform operator perturbation bound |

Detailed statements and assumptions: [Phase 01–02 Open-Problem Resolution Dossier](../phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md).

**C02-1 disposition:** withdrawn as a novelty claim in its current broad form; retained as a future capture-contract requirement. The Phase 02 register is closed at graph-theoretic and conditional-guarantee scope.