# Phase 00 — Mathematical Result Register

**Version:** 0.1. This register distinguishes definitions, formally proved elementary results, computational checks, conjectures and open questions.

## Definitions established

| ID | Result | Status | Limitation |
|---|---|---|---|
| D00-01 | Four typed component spaces Θ, M, K and G | Defined | Internal structure deferred |
| D00-02 | Product state R = Θ × M × K × G | Defined | No independence claim |
| D00-03 | Tagged events for data, experience, validation, revocation and replacement | Defined | Semantics deferred |
| D00-04 | Deterministic update as a total function | Defined | One output per input pair |
| D00-05 | Stochastic update as a measurable probability kernel | Defined | Full measure-theory formalization deferred |
| D00-06 | Directed provenance hyperedge from a finite input set to one output | Defined | Lean uses a membership predicate plus a finite-enumeration witness; this does not establish completeness or causality |
| D00-07 | Strict time rank as a sufficient acyclicity condition for derivation subgraphs | Defined | Does not require every relation to be a DAG |
| D00-08 | Conventions for vector/tensor spaces, optimization, convergence and statistical distances | Defined | Application-specific assumptions remain necessary |

## Elementary Lean 4 results

| ID | Statement | Status | Lean declaration |
|---|---|---|---|
| P00-01 | A deterministic transition function cannot return two unequal outputs for one input pair | Proved | deterministic_output_unique |
| P00-02 | Equality of all four coordinates implies equality of product states | Proved | state_ext |
| P00-03 | Strict natural-number time ordering is transitive | Proved | chronological_order_transitive |
| P00-04 | A strict time-order self-loop is impossible | Proved | strict_time_order_excludes_self_loop |
| P00-05 | Every member of a well-formed finite-input timed hyperedge precedes its output in time | Proved — structural-invariant projection | hyperedge_inputs_precede_output |

These are elementary formal facts, not novel RAIA theorems. P00-05 projects the input-before-output invariant already required to construct a well-formed timed hyperedge. It is not an independent proof that an arbitrary hyperedge satisfies that condition, and it does not establish graph-level acyclicity. The Lean stochastic-transition alias does not itself enforce probability-measure axioms or kernel measurability; those remain mathematical requirements, not formally verified Lean results.

The corrected finite-set representation and all five Lean declarations compiled successfully in pull-request run 16 on corrective commit `83d04f37cc33f49e9625070fd4f94e3fc4499faa`. See the execution log for the push and PR run records.

## Exact finite computational check

Take P = (4/5, 1/5), Q = (3/10, 7/10), and the row-stochastic matrix K = [[9/10, 1/10], [1/5, 4/5]]. Exact arithmetic gives PK = (19/25, 6/25) and QK = (41/100, 59/100). The finite total-variation values are TV(P,Q) = 1/2 and TV(PK,QK) = 7/20. Each row of K sums to one.

Python uses Fraction arithmetic; SageMath independently checks the rational matrix. The initial exact-arithmetic checks passed in run 11, the final push verification passed in run 12, and the pre-correction pull-request checks passed in runs 13 and 14. The corrective PR run 16 also passed both exact-arithmetic jobs. This single example is not a proof of a universal total-variation contraction theorem.

## Candidate contribution

**C00-NOVEL — Unified state-space and transition formalism.** The proposed direction is to describe learning, consolidation, validation, skill modification, revocation and replacement as typed transformations on the heterogeneous system state, allowing deterministic and stochastic semantics.

**Status:** Conjectured as a research contribution; novelty unchecked; no general compositionality theorem proved.

Not established in Phase 00: conflict-free composition, order independence, complete revocation, unrelated-capability preservation, preservation of stochastic guarantees, or novelty over existing literature.

## Open problems

| ID | Question | Deferred to |
|---|---|---|
| O00-01 | What is the concrete structure of memory records and memory stores? | Phases 02–03 |
| O00-02 | What are the formal object and evidence models for skills? | Phases 03–05 |
| O00-03 | What provenance completeness is achievable? | Phase 02 |
| O00-04 | When is the selected state sufficient for a Markov representation? | Phases 03–06 |
| O00-05 | Which measurable spaces and kernels fit the intended system? | Phases 03–07 |
| O00-06 | Which distances express unlearning and retained-capability guarantees? | Phases 07 and 09 |
| O00-07 | Which regularity assumptions ensure optimizer existence or update convergence? | Phases 06 and 10 |
| O00-08 | How should cyclic or non-derivational relationships be recorded? | Phase 02 |
| O00-09 | Does the unified typed transition formalism yield a genuinely new theorem? | Literature review and later phases |

No result is marked Novelty checked or Independently reviewed. The Lean lemmas are mathematical infrastructure, not claimed research contributions.