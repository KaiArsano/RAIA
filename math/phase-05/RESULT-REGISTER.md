# Phase 05 — Result Register

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D05-01 | Finite discounted MDP, stationary policy, and discounted return | Defined | Finite common state/action spaces; bounded rewards |
| D05-02 | Skill record with reference task, applicability domain, lineage, and validation state | Defined | Extraction does not imply validation |
| D05-03 | Guard-partitioned skill composition | Defined | Requires coverage and uniqueness; trajectory closure is additional |
| P05-01 | Bounded expectation difference under finite total variation | Proved on paper | Event-supremum TV; finite common outcome space |
| P05-02 | Fixed-policy discounted simulation bound | Proved on paper | Common initial law, reward and transition discrepancy bounds |
| P05-03 | Source-to-target advantage shift is at most 2δ | Proved on paper | Both skill and baseline policies satisfy the same δ bound |
| P05-04 | Confidence-adjusted positive/negative transfer and abstention interval | Proved on paper; Lean arithmetic consequence checked | Requires a valid source-advantage coverage event and certified task-shift bound |
| P05-05 | Unique state routing under a guard partition | Proved on paper; Lean structural contract checked | Does not prove arbitrary option/termination composition |
| P05-06 | Disjoint evidence intervals cannot share a common scalar value | Proved on paper; Lean interval lemma checked | Only for identical estimand and assumptions |
| R05-01 | Data-driven certification of task similarity under finite experience | Open | Requires sampling and model-misspecification control |
| R05-02 | Transfer guarantee for stochastic temporally extended options across handoff boundaries | Open | Requires explicit semi-MDP and termination semantics |

## Acceptance boundary

The fixed-policy simulation result is an established model-comparison argument. The transfer interval is a conditional corollary. Neither is claimed as a novel theorem. A Lean build confirms only the declarations in the isolated Phase 05 project, not the unformalized finite-MDP proof or the validity of an empirical certificate.
