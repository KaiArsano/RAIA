# Phase 06 — Status and Acceptance

**Status: CONDITIONAL MATHEMATICAL PACKAGE COMPLETE.** The roadmap's bounded-memory continual-improvement result is specified under explicit registry, feedback, availability, storage-cost and behavioural-drift assumptions. Universal catastrophic-forgetting prevention and optimal memory allocation are not claimed.

## Required result

The learning state separates shared parameters, external memory, active skill records and provenance/dependency records. The admission controller maintains distinct active-skill and provenance-archive budgets, preserves protected skills, and refuses infeasible updates.

The package provides:
- Two-budget admission and protected-set invariants.
- Dependency-DAG Lipschitz sensitivity and a policy-head return-drift bound, conditional on complete execution dependencies and verified local constants/movements.
- Full-information fixed-share tracking for a fixed validated pool within each epoch, with regret depending on active size K≤C, horizon T, and comparator switches S.
- A registry-projection penalty when a global comparator is unavailable in active memory, plus a no-reload omitted-skill lower bound.
- An Exp3 fixed-comparator alternative under non-anticipating bandit feedback; it is not a switching-aware bandit result.
- Availability-segmented selection when applicability/validation makes only a known nonempty skill set available, with a safe fallback and explicit reset cost.
- Weighted active-storage capacity with per-skill metadata cost, a capacity-dependent fixed-share upper bound, and a weighted omitted-skill lower bound.
- Epoch-wise replacement bounds and cumulative stability–plasticity accounting that separate selector regret, missing-skill approximation and protected behavioural drift.

## Verification scope

The Phase 06 Lean source contains registry invariants, finite-capacity omission, drift-sum and stability–plasticity arithmetic, potential-to-regret algebra, projection-gap composition, weighted storage/cardinality inequalities, availability-segment summation and a finite omitted-skill witness. The first isolated build on code snapshot `c6b20a07d95b2e405261a99201f08779e63115c8` found two compile errors in the added declarations: multiplication order in `regret_bound_from_potential`, and unsupported `∑ ... in retained` syntax in `resident_storage_lower_bound`. The source was corrected using `simpa [mul_comm]` and Finset membership notation. The corrected Phase 06 source is now at blob `21f9f092f0e546dac30af542908c12f741901384`, but a subsequent Lean build has not executed. The target still does **not** formalize the full fixed-share potential proof, Exp3 potential proof, sleeping-expert regret theorem, complete DAG recursion, or a concrete neural architecture.

Python/Sage fixtures check fixed-share path-prior normalization, finite one-switch regret, capacity/projection costs, exhaustive finite Exp3 feedback, availability segments and weighted storage capacity. Both suites passed on `c6b20a07d95b2e405261a99201f08779e63115c8`, and their files are unchanged in later commits.

The newest isolated Phase 05–06 workflow is gated with `action_required` and has zero jobs; it is not a pass.

## Assumptions and boundaries

Fixed-share assumes full information and a fixed active pool within an epoch. Availability-segmented tracking is a conservative reset construction and can have linear total bound when availability changes every round; it is not a general specialist/sleeping-experts guarantee. Exp3 is for a fixed comparator under non-anticipating bandit feedback. The projection penalty is essential for a global comparator outside the active registry.

Weighted storage is a persistent storage-cost model, not a compression/retrieval-fidelity theorem. The omitted-skill lower bounds assume no mid-epoch loading. Behavioural retention requires a complete execution graph, valid local Lipschitz constants, certified movements and the actual policy-head sensitivity map. Record retention alone is not behavioural preservation.

**Novelty:** no novelty or priority claim. Fixed-share, tracking regret, Exp3, sleeping-expert methods, weighted budget models and Lipschitz path composition are established ingredients.

**Acceptance:** the Phase 06 required mathematical result is complete for the stated finite-registry/feedback/storage model. The broader open items are architecture-specific dependency certification, dynamic-comparator bandit tracking, optimal memory allocation, bit-level compression/retrieval and later-phase revocation semantics.
