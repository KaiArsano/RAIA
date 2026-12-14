# Phase 06 — Status and Acceptance

**Status: CONDITIONAL MATHEMATICAL PACKAGE COMPLETE.** The roadmap's bounded-memory continual-improvement, stability, and capacity/regret relationship is specified under explicit full-information or fixed-comparator bandit models, registry capacities, and behavioural-drift certificates. No universal catastrophic-forgetting or optimal memory-allocation result is claimed.

## Required result

The learning state distinguishes model parameters, external memory, active skill records, and provenance/dependency records. The admission policy has two distinct budgets: active-skill capacity C and provenance/tombstone capacity BG. A candidate must pass Phase 04 and Phase 05 validation; an update is rejected or deferred if the protected set or either capacity would be violated. Versioning and evidence keys distinguish refinement, conflict, and obsolescence.

The continual-learning selector now has:
- Full-information fixed-share tracking regret for a pool of K<=C validated skills, with explicit horizon T and comparator switch count S.
- A projection/registry-approximation penalty when a global comparator is not represented in the active pool.
- A lower bound showing that, under one-slot-per-skill capacity and no mid-epoch reload, an omitted skill can force regret T.
- An Exp3 fixed-comparator alternative when only selected-skill feedback is observed.
- An epoch-reset bound for pool replacement between epochs.
- Cumulative protected-skill performance drift from per-update sensitivity certificates and a stability–plasticity utility inequality.

The dependency-DAG theorem gives a sufficient path-product bound under complete execution dependencies and local Lipschitz contracts. A policy-head TV sensitivity result converts that output perturbation into a discounted return-drift budget.

## Verification scope

The isolated Lean target checks registry invariants, finite-capacity omission, drift-sum and stability–plasticity arithmetic, average-regret normalization, scalar dependency-bound composition, a generic potential-to-regret algebra consequence, registry approximation composition, and the finite omitted-skill linear-loss witness. It does **not** formalize the full fixed-share potential theorem, Exp3 potential argument, DAG path recursion, policy-TV simulation bound, or an actual neural architecture.

Python checks a fixed-share path-prior normalization, one-switch tracking-regret fixture, capacity/projection lower-bound fixture, finite Hedge sequence, and exhaustive finite Exp3 feedback tree. SageMath independently checks the exact fixed-share path prior, capacity lower bound, existing memory invariants, and dependency path-sum fixtures.

## Assumption boundaries

Fixed-share tracking requires full-information losses and a fixed active pool within an epoch. Exp3 covers a fixed comparator under bandit feedback, not a changing comparator. The global comparator bound includes the loss approximation of projecting unavailable skills into the active registry. If a skill has no representation in the registry and no reload is possible, a regret guarantee against it is impossible without an explicit approximation or retrieval mechanism.

The behavioural-drift theorem needs the complete execution dependency graph, valid local Lipschitz constants, and certified per-update parameter movement. Record preservation is not behavioural preservation. A finite archive preserves provenance only while its capacity is sufficient; infeasible updates must be refused or use a separately specified external archive.

**Novelty:** no novelty or priority claim. Fixed-share, tracking regret, Exp3, and Lipschitz path composition are established tools. The explicit RAIA specialization keeps capacity, switches, registry approximation, and protected drift separate.

**Acceptance:** conditional mathematical requirements complete; optimal memory allocation, bit-level memory/retrieval complexity, dynamic-comparator bandit regret, and architecture-specific certification remain outside the proved model.
