# Phase 06 — Candidate Novelty Assessment

**Candidate:** Bounded-memory stability–plasticity guarantee.  
**Decision:** formal specification and conditional invariants retained; theorem-level novelty not established; no novelty claim.

## 1. Results retained

The protected-set update invariant, one-for-one capacity preservation, finite-capacity impossibility, cumulative drift budget, and regret bookkeeping theorem are valid conditional results at their declared level.

## 2. Why no novelty claim is made

Memory-constrained continual learning, stability–plasticity, catastrophic forgetting, and regret-aware memory selection have been studied extensively. The formal statements in this phase are elementary structural and arithmetic facts; they do not establish a new algorithmic rate, optimal allocation rule, or general neural-network stability guarantee.

## 3. Differentiating research questions

A later research result would need a specified learning algorithm, a formal notion of memory cost, a task/loss sequence model, a retention metric, and a regret comparator. A genuinely new contribution might be a tight necessary-and-sufficient tradeoff among bounded memory, protected behavior, adaptation gain, and selective revocation. No such result is proved here.

## 4. Final decision

Keep the definitions and verified consequences as an auditable foundation. Do not claim novelty, priority, or general prevention of catastrophic forgetting.


## 2026-12-14 extension novelty disposition

No novelty or priority claim is made for the bounded-memory protected-set invariant, capacity refusal, DAG path-product propagation, discounted policy sensitivity, or Hedge regret theorem. The results are explicit compositions of finite-set invariants, Lipschitz inequalities, the existing discounted-MDP simulation bound, and standard full-information exponential weights. The actual RAIA dependency graph and its quantitative constants are not yet established.


## Final Phase 06 novelty-risk disposition — 14 December 2026

- Fixed-share tracking is established Herbster–Warmuth expert-tracking theory, specialized to validated skill pools.
- Exp3 is established adversarial-bandit theory and is stated only for a fixed comparator.
- The registry approximation penalty is a direct add/subtract loss decomposition; the omitted-skill lower bound is a direct adversarial/counting construction in the one-slot/no-reload memory model.
- DAG path-sum sensitivity is a standard induction/composition of local Lipschitz bounds; the concrete architecture premise remains to be established.
- No Phase 06 theorem is claimed as novel or priority-establishing. Dynamic-comparator bandit tracking and optimal bit-level memory allocation are unsupported by the present model.
