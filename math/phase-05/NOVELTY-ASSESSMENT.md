# Phase 05 — Candidate Novelty Assessment

**Candidate:** Conditional skill-transfer certificate based on task discrepancy and source-task advantage.  
**Decision:** useful RAIA specification; theorem-level novelty not established; no novelty claim.

## 1. Candidate result

The target-task advantage of a fixed skill over a fixed baseline lies in [Ĝ−η−2δ, Ĝ+η+2δ], where η is a valid source-evaluation error radius and δ is a fixed-policy discounted simulation bound derived from reward and transition discrepancies.

## 2. Why the result is not claimed as novel

The sensitivity of discounted-MDP values to reward and transition changes is established in the MDP simulation-lemma literature. Transfer learning and hierarchical policy composition also have established research histories. The Phase 05 result is a disciplined combination of these ingredients for a typed skill record with an applicability domain, not a proved new transfer principle.

## 3. What remains open

Possible future work includes finite-sample certification of the task-distance bounds under dependent experience data, uncertainty in state/action mappings, robust transfer under a family of possible target MDPs, and trajectory-level guarantees for stochastic options with explicit handoffs. These are research questions, not results of this phase.

## 4. Final decision

Retain the conditional mathematics and machine-checked consequences. Do not claim firstness, novelty, or universal transfer safety.


## 2026-12-14 extension novelty disposition

No novelty or priority claim is made for trajectory importance sampling, Hoeffding plus a finite-class union bound, option/semi-MDP Bellman semantics, or a TV-based Bellman perturbation argument. The presented finite-horizon OPE and direct semi-MDP comparison are scoped derivations of established tools. The candidate split and direct duration-kernel assumption are explicit applicability conditions, not novelty claims.


## Final Phase 05 novelty-risk disposition — 14 December 2026

- Finite-dictionary selection with an independent holdout, per-decision importance sampling and finite-class Hoeffding are standard specializations.
- The target-applicability rule and contradictory-evidence freeze are direct confidence-interval/version-state consequences.
- The bounded-duration primitive-to-option result is a maximal-coupling and union-bound derivation followed by a semi-MDP Bellman perturbation argument. It is not claimed as a new coupling principle.
- Offline hierarchical skill discovery from trajectories is active prior art (including the 2026 LOKI and HiSD works in the literature map); the RAIA finite dictionary is not a new unsupervised discovery algorithm.
- No Phase 05 theorem is claimed as novel or priority-establishing. Unbounded options or changed/hidden option semantics are outside the coupling result.
