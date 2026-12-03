# Phase 02 — Result Register

**Status:** Graph-level foundations and finite closure proof drafted; sign-off pending.

## Definitions

| ID | Definition | Status | Limitation |
|---|---|---|---|
| D02-01 | Artifact set \(V\), activity set \(A\), and derivation hyperedges | Defined | Scope must be declared |
| D02-02 | Finite-input directed hyperedge \(I_e\to o_e\) | Defined | Joint derivation abstraction |
| D02-03 | Direct potential-dependency relation \(u\to_G v\) | Defined | Depends on justified edge semantics |
| D02-04 | Reflexive-transitive reachability \(\to_G^\ast\) | Defined | Registered graph only |
| D02-05 | Revocation inspection closure \(\operatorname{Cl}_G(F)\) | Defined | Inspection boundary, not deletion set |
| D02-06 | Edge soundness and coverage completeness | Defined | Require a declared true dependency relation |

## Proved results

| ID | Statement | Status | Evidence / limitation |
|---|---|---|---|
| P02-01 | The reachability closure contains \(F\), is forward closed, and is contained in every forward-closed superset of \(F\) | Proved in Lean 4 | Relative to the registered dependency relation |
| P02-02 | The finite iterative closure stabilizes after at most \(|V|-|F|\) strict additions | Proved in FOUNDATIONS.md | Assumes finite \(V\) and monotone OR propagation |

The minimality result is standard graph/reachability mathematics and is not claimed as novel.

## Computational checks

A finite hypergraph example checks OR-based propagation, a multi-input edge, a cycle, closure idempotence, monotonicity, and minimality by exhaustive enumeration of all closed supersets in the small test universe. Python is the quick check; SageMath independently checks the finite-set example.

## Candidate contribution

**C02-1 — Cross-layer revocation coverage.** Characterize the conditions under which provenance capture across data, model parameters, optimizer state, memory, skills, indexes, caches, checkpoints, and deployments is sound and coverage-complete, and determine when its least dependency closure forms a sufficient inspection boundary.

**Status:** Open; no novelty claim.

## Open problems

- O02-01: Define evidence for derivation beyond same-activity use/generation.
- O02-02: Prove or bound coverage completeness for stochastic training and shared parameters.
- O02-03: Include optimizer state, model versions, caches, indexes, and deployed copies.
- O02-04: Handle incomplete traces and unknown external dependencies.
- O02-05: Characterize acceptable conservative over-approximation.
- O02-06: Connect dependency closure to behavioral guarantees and unlearning proofs.

No Phase 02 result is marked novel or independently reviewed.
