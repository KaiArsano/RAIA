# Phase 02 — Execution and Research Log

**Record version:** 0.3  
**Branch:** research/phase-01-02-separability-provenance  
**Verified resolution revision:** 01ddae4186bf34023c9d1f73e33799447a4ab3d0  
**Scope:** Provenance definitions, graph theory, formal closure proofs, and finite verification.

## 1. Workflow compliance

- Re-read the roadmap, workflow, and Phase 00 foundations.
- Used the approved mathematical-verification exception for Lean 4, Python, SageMath, and CI only.
- No RAIA implementation, model training, or practical AI experiment was performed.

## 2. Resolutions completed one by one

The ten Phase 02 open questions now have individual mathematical/specification dispositions in [OPEN-PROBLEM-RESOLUTIONS.md](../phase-01-02/OPEN-PROBLEM-RESOLUTIONS.md):

- O02-01: typed edge evidence distinguishes usage/generation from derivation and possible dependency.
- O02-02: each shared-parameter training step is represented by a multi-input transition hyperedge.
- O02-03: PRNG, optimizer, scheduler, and checkpoint lineage are specified.
- O02-04: versioned artifact/activity/replica/deployment identifiers are specified.
- O02-05: incomplete but bounded traces use lower/upper closure envelopes.
- O02-06: upper closure is the least guaranteed review set and minimizes nonnegative additive review cost.
- O02-07: cycles and non-derivational relations use versioned artifacts and typed traversal policy.
- O02-08: external services and replicas use traceable or opaque boundary nodes.
- O02-09: closure equality is conditional on soundness/coverage; broad C02-1 novelty is withdrawn.
- O02-10: a conditional DAG sensitivity recurrence links reprocessing residuals to output error.

Production recorder completeness and successful machine unlearning remain explicit validation obligations, not claimed results.

## 3. Finite and formal verification

Lean 4 verifies the registered-closure minimality theorem, closure monotonicity/idempotence, direct-edge soundness and coverage implications, exact closure correspondence under both assumptions, and dependency-relation monotonicity.

The existing Python/Sage fixture exhausts all 256 source subsets over the eight-artifact graph and all 6,561 nested source-set pairs.

The new open-problem fixtures use exact rational arithmetic:
- Python checks finite Markov-kernel perturbation and bounded-utility/TV inequalities, uncertain-edge closure envelopes and weighted minimality, task-context overlap, backward state slicing, training trace completeness, opaque external boundaries, typed edge propagation, and DAG sensitivity.
- SageMath independently checks finite Markov-kernel perturbation inequalities, closure envelopes, weighted closure minimality, and DAG sensitivity.

All fixtures are finite and synthetic; they do not measure a production capture service or a live RAIA model.

## 4. Test correction record

An earlier expanded run failed because the Sage script used unsupported two-argument rational constructors such as \`QQ(1,2)\` and \`QQ(3,2)\`. These were changed to exact Sage rational divisions, e.g. \`QQ(1)/QQ(2)\`. The earlier failures are preserved in GitHub Actions and are not counted as passes.

## 5. Final verification

The complete Phase 00–02 suite passed on resolution revision 01ddae4186bf34023c9d1f73e33799447a4ab3d0:

- [Push run 49](https://github.com/uzairjaved-prog/RAIA/actions/runs/47115754246): Python, Lean 4, SageMath — all passed.
- [Pull-request run 50](https://github.com/uzairjaved-prog/RAIA/actions/runs/47115766002): Python, Lean 4, SageMath — all passed.

## 6. Research boundary

Phase 02 is complete at the graph-theoretic and conditional-guarantee scope. A real provenance capture system must still demonstrate edge soundness/coverage; opaque external dependencies preclude unsupported completeness claims; graph closure alone does not establish successful machine unlearning.