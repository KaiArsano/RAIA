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

## Open problems

- O02-01: Define evidence for derivation beyond same-activity usage/generation.
- O02-02: Prove or bound coverage completeness for stochastic training and shared parameters.
- O02-03: Include optimizer state, versions, caches, indexes, and deployed copies in a concrete capture design.
- O02-04: Detect or bound incomplete traces and unknown external dependencies.
- O02-05: Characterize acceptable conservative over-approximation and its review cost.
- O02-06: Connect dependency closure to behavioral guarantees and later unlearning proofs.

Cross-method verification is recorded in the Phase 01–02 independent verification report.