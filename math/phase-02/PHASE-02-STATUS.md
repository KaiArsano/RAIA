# Phase 02 — Status and Acceptance Gate

**Status:** Graph-level mathematical foundation drafted; not signed off.

## Delivered

- Typed artifact, activity, and finite-input derivation-hyperedge model.
- Explicit distinction between usage, generation, and derivation.
- Direct dependency relation and reflexive-transitive reachability.
- OR-based revocation inspection closure for multi-input hyperedges.
- Least-forward-closed-superset theorem with proof.
- Finite iteration termination bound.
- Edge soundness and coverage-completeness definitions.
- Explicit limitations for incomplete provenance and graph-to-behavior inference.
- Initial literature review covering W3C PROV, provenance semirings, MLflow2PROV, DLProv, and implicit ML provenance.
- Lean and finite computational verification.

## Not yet established

- Sound and coverage-complete provenance capture for a real learning system.
- A causal or behavioral interpretation of every dependency edge.
- Complete tracking of shared parameters, optimizer state, memory, skills, caches, checkpoints, and deployed artifacts.
- A theorem that graph closure itself guarantees successful unlearning.
- Novelty or independent review of the cross-layer revocation-coverage candidate.

## Acceptance gate

Phase 02 must not be declared complete until the scope and capture assumptions are validated for the intended system, missing-dependency cases are addressed, the relationship between graph closure and later unlearning guarantees is proved, and the research is independently reviewed. The current deliverables establish the graph-theoretic foundation only.
