# Phase 05 — Result Register

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D05-01 | Finite discounted MDP, stationary policy, and discounted return | Defined | Finite common state/action spaces; bounded rewards |
| D05-02 | Skill record with reference task, applicability domain, lineage, and validation state | Defined | Stored skill may be extended; transfer theorem requires a stationary Markov policy representation |
| D05-03 | Guard-partitioned skill composition | Defined | Requires coverage and uniqueness; trajectory closure is additional |
| P05-01 | Bounded expectation difference under finite total variation | Proved on paper | Event-supremum TV; finite common outcome space |
| P05-02 | Fixed-policy discounted simulation bound | Proved on paper | Same stationary Markov policy in both tasks; common finite state/action spaces, discount, initial law, and reward/transition discrepancy bounds |
| P05-03 | Source-to-target advantage shift is at most 2δ | Proved on paper | Skill and baseline are stationary Markov policies; both satisfy the same δ bound in the aligned tasks |
| P05-04 | Confidence-adjusted positive/negative transfer and abstention interval | Proved on paper; Lean arithmetic consequence checked | Requires valid source-advantage coverage and certified task-shift bounds for both stationary Markov policies |
| P05-05 | Unique state routing under a guard partition | Proved on paper; Lean structural contract checked | Does not prove arbitrary option/termination composition |
| P05-06 | Disjoint evidence intervals cannot share a common scalar value | Proved on paper; Lean interval lemma checked | Only for identical estimand and assumptions |
| P05-07 | Uniform high-probability reward and transition discrepancy certificate from balanced finite-MDP samples | Proved on paper only; not Lean-formalized | Independent bounded reward and next-state samples from every state-action pair in both tasks; not arbitrary trajectory data |
| P05-08 | A finite disjoint guard partition composes stationary Markov component policies into a stationary Markov policy | Proved on paper only; not Lean-formalized | Establishes policy-kernel validity, not option-duration or trajectory-level improvement |
| R05-01 | Data-driven certification of task similarity under finite trajectory data | Conditionally completed for the declared IID bounded-horizon policy-class model | P05-10 and P05-13 give simultaneous policy-class and per-decision OPE/task discrepancy certificates using independent held-out episodes, known target-support propensities, and a common within-task initial law. Arbitrary dependent logs and unsupported actions remain outside the theorem. |
| R05-02 | Transfer guarantee for stochastic temporally extended options across handoff boundaries | Conditionally completed for shared-semantics bounded-duration options | P05-15 and P05-16 derive terminal-state/duration TV and semi-MDP value bounds from a uniform primitive-step discrepancy when initiation, intra-option, termination and randomization semantics agree and duration is at most L. Unbounded durations, hidden task-specific option state, and changed termination semantics remain outside the theorem. |

## Acceptance boundary

The fixed-policy simulation result is an established model-comparison argument. The transfer interval is a conditional corollary. Neither is claimed as a novel theorem. A Lean build confirms only the declarations in the isolated Phase 05 project, not the unformalized finite-MDP proof or the validity of an empirical certificate.


## Extension results added on the execution branch

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D05-04 | Option initiation, intra-option policy, termination, duration, and terminal-state semantics | Defined in extended foundations | Semi-MDP assumption; termination almost surely in finite positive time |
| P05-09 | Uniform finite-class trajectory OPE certificate for extracted skills | Proved on paper | Finite horizon, bounded rewards, known behaviour propensities with target support bounded below, IID validation episodes under a common initial-history law, nonempty finite candidate class selected on separate extraction data |
| P05-10 | Policy-class trajectory task discrepancy and target-advantage interval | Proved on paper | Two aligned tasks, independent held-out datasets, common finite candidate class, overlap and bounded importance weights; not a transition-kernel metric |
| P05-11 | Semi-MDP fixed-meta-policy simulation bound | Proved on paper | Direct TV discrepancy premise on joint duration/terminal-state kernel; not derived from primitive-step discrepancy |
| P05-12 | Version-aware contradictory evidence rule | Defined and proved as interval logic | Evidence keys must identify the same scalar estimand; disjoint intervals trigger contested/freeze, not silent merge |

### Updated acceptance boundary

The new results address trajectory evaluation and temporal-option transfer only in restricted finite-horizon/finite-class settings. Skill extraction is guaranteed only within the candidate class selected independently of evaluation data. General dependent trajectory logs, unsupported actions, policy classes selected on evaluation outcomes, primitive-to-option discrepancy derivation, and arbitrary history-dependent options remain open. The new Lean residual theorem is an algebraic consequence conditional on the Bellman residual premise; it does not formalize the stochastic semi-MDP theorem.


## Advanced results added on the execution branch

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| P05-13 | Uniform finite-class per-decision importance-sampling OPE | Proved on paper | Finite horizon, bounded rewards, IID held-out episodes, target-support overlap, common initial-history law, common environment kernels, finite fixed candidate class |
| P05-14 | Concrete finite-dictionary skill extraction with independent validation and positive-gain certificate | Proved on paper | The guarantee is within the declared dictionary; selection and validation samples are disjoint; no optimality outside the dictionary is implied |
| P05-15 | Primitive-to-option termination-kernel and reward discrepancy bounds under bounded duration | Proved on paper | Uniform primitive-step TV/reward discrepancy, shared initiation/intra-option/termination semantics and randomization, aligned history, deterministic duration cap L |
| P05-16 | Primitive-to-option semi-MDP value-transfer bound | Proved on paper | Uses the derived option kernel bound and the semi-MDP Bellman contraction; initial-law mismatch adds a separate TV term |
| N05-02 | Primitive-to-option coupling as a novelty claim | Not claimed; specialist review required | Maximal coupling and union bound are standard; the RAIA theorem is a scoped composition under shared option semantics and bounded duration |

### Updated programme boundaries

The previously open primitive-to-option discrepancy subproblem is now closed under the explicit bounded-duration/shared-semantics assumptions of P05-15. Unbounded durations, task-specific hidden option inputs, different termination semantics, non-uniform primitive discrepancies, unsupported actions, and arbitrary dependent logs remain outside the result. The extraction theorem selects from a fixed finite dictionary; it does not prove discovery of a unique optimal skill from arbitrary experience.


## Doubly robust evaluation and diagnostics extension

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| P05-17 | Per-decision doubly robust OPE with a uniform finite-class confidence interval | Proved on paper | Independent nuisance training and IID holdout; for every evaluated policy, either the behaviour propensity is correct on target support or the target Bellman Q model is correct; bounded fitted Q/V and positivity |
| P05-18 | ESS diagnostic and clipping-bias accounting | Defined and derived | ESS is diagnostic only; clipped estimator requires an externally or independently bounded tail-bias term added to the interval |
| D05-05 | Demonstration/inverse-reward identifiability boundary | Defined | Demonstrations can propose executable policies, but reward functions are not generally uniquely identified; policy validation remains separate |
| N05-03 | Doubly robust OPE/ESS/clipping as a novelty claim | Not claimed | Established off-policy estimation methods; RAIA supplies an explicit finite-horizon, finite-class, bounded-score specification |
