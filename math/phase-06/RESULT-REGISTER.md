# Phase 06 — Result Register

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D06-01 | Finite skill universe, capacity, protected set, and retained-set invariant | Defined | Each distinct skill occupies one slot |
| D06-02 | One-for-one replacement of an optional skill | Defined | Requires a candidate outside memory and an unprotected victim |
| P06-01 | Protected-set preservation under optional replacement | Proved on paper; Lean structural theorem checked | Record-level invariant only |
| P06-02 | Capacity is unchanged under one-for-one replacement | Proved on paper; Lean cardinality theorem checked | Requires exact single-slot replacement |
| P06-03 | A candidate is retained after a valid replacement | Proved on paper; Lean membership theorem checked | Does not imply task performance |
| P06-04 | A finite type whose cardinality exceeds capacity cannot be wholly retained | Proved on paper; Lean finite-cardinality theorem checked | One slot per distinct skill |
| P06-05 | Cumulative protected-performance drift is bounded by the sum of per-update drift bounds | Proved on paper; Lean finite-sum inequality checked | Per-step behavioral drift is an assumption/certificate |
| P06-06 | Net validated plasticity gain minus retention-loss budget lower bound | Proved on paper; Lean arithmetic theorem checked | Requires one compatible aggregate evaluation functional |
| P06-07 | Average regret is at most cumulative regret budget divided by horizon | Proved on paper; Lean arithmetic theorem checked | Does not establish an algorithmic regret rate |
| P06-08 | Per-update behavioural drift is bounded by a Lipschitz constant times movement in the complete execution-dependency projection | Proved on paper only; not Lean-formalized | Requires complete dependency coverage, a justified Lipschitz constant, and a certified movement bound; not derived for an implemented RAIA model |
| R06-01 | Establish complete execution-dependency coverage and derive numerical sensitivity/movement bounds for an implemented system | Open | P06-08 gives a sufficient abstract Lipschitz condition; no concrete RAIA dependency projection or sensitivity constants have been verified |
| R06-02 | Achieve a sublinear regret bound under a specified bounded-memory update algorithm | Open | Algorithm, feedback, loss class, and memory model not selected here |
| R06-03 | Joint optimality of memory allocation, stability, plasticity, and future revocation | Open | Requires a coupled optimization model and later-phase semantics |

## Acceptance boundary

The Lean target verifies the finite-set update invariants and arithmetic consequences listed above. It does not formalize a neural network, a concrete continual-learning optimizer, a regret theorem for an algorithm, or behavioral non-interference of a model. No novel theorem is claimed.
