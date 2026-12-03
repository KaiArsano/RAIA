# Phase 02 — Execution and Research Log

**Record version:** 0.1  
**Branch:** \`research/phase-01-02-separability-provenance\`  
**Scope:** Provenance definitions, graph theory, Lean proof of closure minimality, and finite verification.

## 1. Workflow compliance

- Re-read the current roadmap, workflow, and Phase 00 foundations.
- Used the Phase 00 mathematical-verification exception for Lean, Python, SageMath, and CI only.
- No RAIA implementation, model training, or practical AI experiment was performed.

## 2. Research decisions

- Kept entities/artifacts, activities, and derivations conceptually distinct.
- Used finite-input directed hyperedges as an abstraction for multi-input derivations.
- Required influence justification for derivation; co-occurrence or same-activity use is insufficient.
- Used OR propagation for the revocation inspection closure: one affected input causes the output to be examined.
- Explicitly distinguished the inspection closure from the set that must be deleted.
- Distinguished edge soundness from coverage completeness.
- Defined the closure as graph reachability and proved its least-forward-closed-superset property.

## 3. Finite test fixture

The verification fixture contains two multi-input derivations, a downstream chain, and a cycle. It checks:
- a source with no downstream dependency is not spuriously added;
- an output with one affected input is included for inspection even if another hyperedge input is not affected;
- cycles terminate under finite monotone closure;
- closure is idempotent and monotone;
- the computed closure is included in every forward-closed superset containing the source set.

The fixture is deliberately finite and synthetic. It is not an empirical provenance capture test.

## 4. Verification history

The Lean, Python, and SageMath results are recorded below after the corresponding GitHub Actions run completes. A test file being present is not a passing test.

## 5. Verification outcome — GitHub Actions run 19

Run 19 on commit `edad5223505711fdc52dd1483df67182c5a501ac` completed successfully:
- Python mathematical checks: **passed**, including the Phase 02 finite dependency-closure fixture.
- Lean 4 formal checks: **passed**, including source inclusion, forward closure, and the least-forward-closed-superset theorem.
- SageMath mathematical checks: **passed**, independently checking the finite closure example, monotonicity, and idempotence.

Run: [GitHub Actions run 19](https://github.com/uzairjaved-prog/RAIA/actions/runs/47104395543).

The fixture is synthetic and finite. It does not measure real-world capture coverage or the correctness of actual model-training lineage.

## 6. Research status

The finite registered-closure theorem is formalized. It does not prove that a real RAIA provenance graph is complete, that every recorded edge is causally valid, or that graph closure alone performs or verifies unlearning.
