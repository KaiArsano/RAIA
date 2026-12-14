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
| R06-02 | Achieve a sublinear regret bound under a specified bounded-memory update algorithm | Conditionally completed for switch-controlled full-information tracking and fixed-comparator bandit feedback | P06-12 and P06-15 give fixed-pool Hedge/fixed-share tracking; P06-16 charges loss from registry projection; P06-17 proves a linear lower bound for omitted skills with no mid-epoch loading; P06-18 gives fixed-comparator Exp3. Full-information regret is sublinear when the switch complexity A(K,T,S)=o(T); arbitrary S=Theta(T), switching-aware bandit regret, and optimal memory allocation are not claimed. |
| R06-03 | Joint optimality of memory allocation, stability, plasticity, and future revocation | Open | Requires a coupled optimization model and later-phase semantics |

## Acceptance boundary

The Lean target verifies the finite-set update invariants and arithmetic consequences listed above. It does not formalize a neural network, a concrete continual-learning optimizer, a regret theorem for an algorithm, or behavioral non-interference of a model. No novel theorem is claimed.


## Extension results added on the execution branch

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| D06-03 | Active registry and separate provenance/tombstone archive capacities | Defined in extended foundations | Required lineage records consume archive capacity; storage is not assumed free on eviction |
| P06-09 | Two-budget bounded-memory admission invariant | Proved on paper | Candidate must pass Phase 04/05; replacement chooses only optional victim; infeasible archive update is refused |
| P06-10 | Finite-DAG path-sum dependency propagation bound | Proved on paper | Requires complete dependency graph and valid local Lipschitz contracts/parameter movement |
| P06-11 | Protected policy-head return sensitivity from policy-TV bound | Proved on paper | Fixed finite discounted MDP and policy-head TV metric; actual model output map remains to be established |
| P06-12 | Hedge regret for fixed finite validated skill pool | Proved on paper | Full-information losses in [0,1], no pool changes within an epoch; epoch-reset guarantee only for the changing pool |
| P06-13 | Cumulative stability–plasticity accounting from per-update gain/drift contract | Proved on paper | Common declared aggregate utility and separately valid gain/drift certificates |
| P06-14 | Dependency movement scaled by a nonnegative sensitivity constant | Lean-checked contract | Proves monotone scalar composition only; does not formalize the DAG or architecture |

### Updated acceptance boundary

The extension specifies an admission algorithm with an active-skill and provenance-archive budget and proves its invariants. It adds a conditional DAG path-sum bound and a concrete full-information algorithm-specific regret theorem for fixed-pool epochs. It does not establish complete dependencies or constants for an actual RAIA implementation, regret with bandit feedback or a global changing comparator, optimal memory allocation, or behavioural preservation in a trained model.


## Advanced results added on the execution branch

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| P06-15 | Fixed-share tracking-regret theorem for validated skills | Proved on paper | Full-information feedback, fixed active pool within an epoch, K≤C; regret depends on horizon T and comparator switch count S |
| P06-16 | Global-comparator bound with an explicit registry-projection approximation cost | Proved on paper | Requires a declared projection from global catalogue skills into the active pool; omitted-skill loss gaps are charged explicitly |
| P06-17 | Linear-regret lower bound against an omitted skill in a fixed no-reload epoch | Proved on paper | Slot-count capacity model and no mid-epoch loading; any unrepresented skill may be made uniquely optimal |
| P06-18 | Exp3 expected regret against the best fixed active skill | Proved on paper | Bandit feedback and fixed comparator only; does not prove switching-aware bandit regret |
| N06-02 | Fixed-share/Exp3 regret theorem as novelty claim | Not claimed | Established online-learning algorithms; RAIA contribution is the explicit capacity, switch-count, and registry-approximation accounting |

### Updated programme boundaries

The earlier fixed-pool Hedge theorem is strengthened by fixed-share tracking under full information and a fixed-comparator Exp3 alternative under bandit feedback. The bound explicitly depends on active capacity K≤C, horizon T, switch count S, and the loss penalty for unavailable skills. Dynamic-comparator bandit tracking, optimal memory allocation, bit-level compression/retrieval cost, and implementation-specific behavioural guarantees remain open.


## Availability-aware and weighted-storage extension

| ID | Result | Status | Scope / caveat |
|---|---|---|---|
| P06-19 | Availability-segmented fixed-share tracking for a known awake-skill set | Proved on paper | Full information; reset when the availability set changes; comparator must be available every round; conservative bound can be linear if availability changes every round |
| P06-20 | Weighted storage capacity bound and weighted omitted-skill lower bound | Proved on paper | Each skill has declared positive storage cost plus selector metadata; fixed pool/no mid-epoch loading; does not model compressed retrieval or fidelity |
| N06-03 | Sleeping-expert and weighted-storage extensions as novelty claims | Not claimed | Segmented reset is a conservative fixed-share reduction; general specialist algorithms and cost-budgeted advice are established related literature, not RAIA inventions |
