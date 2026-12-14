# RAIA Phases 04–06 — Integration Contract and Acceptance Boundary

## 1. Typed hand-off

The restricted mathematical interfaces are
\[
\mathsf{CausalLesson}_{04}
\longrightarrow
\mathsf{SkillCandidate}_{05}
\longrightarrow
\mathsf{ValidatedSkill}_{05}
\longrightarrow
\mathsf{LearningUpdate}_{06}.
\]
Every hand-off retains the exact context key, evidence assumptions, provenance roots, and uncertainty level.

- **Phase 04 output:** causal estimand, candidate SCM class, identification/partial-identification result, confidence set or confidence sequence, provenance, and supported/rejected/abstain status.
- **Phase 05 output:** candidate policy or option, applicable task/population/horizon, logging support, evaluation interval, transfer interval, and lineage.
- **Phase 06 input:** only a candidate satisfying both preceding validation contracts. Admission must satisfy active-memory and provenance-archive capacities. Every mutable dependency capable of affecting a protected skill must be represented in the dependency graph.

A nonidentified or abstaining causal lesson cannot silently become a validated skill. A skill with unsupported target actions cannot receive a positive transfer certificate. A registry insertion cannot be accepted if it breaks a protected-set or provenance-capacity invariant.

## 2. Statistical uncertainty ledger

For countably indexed causal lessons and evaluation looks, one valid allocation is
\[
\alpha_{j,n}^{04}=
\frac{\alpha_{04}}{j(j+1)n(n+1)}.
\]
The double sum over positive integers is \(\alpha_{04}\). For the finite trajectory candidate class, split extraction and evaluation data and allocate \(\alpha_{05}\) across the two task-specific streams and the candidate set.

On the intersection of valid Phase 04 and Phase 05 coverage events, the probability is at least \(1-\alpha_{04}-\alpha_{05}\), by the union bound. This does not require independence between the phase events. However, every component validity argument must hold under the actual data-selection protocol. If the same outcomes are used to select and evaluate a policy, the fixed-class bound is not valid without an additional adaptive inference argument.

## 3. Deterministic update invariants and behavioural bounds

Conditional on feasible update commits, the admission theorem preserves
\[
\mathcal P_t\subseteq\mathcal K_t,\quad
|\mathcal K_t|\leq C,\quad
g_t^{\rm archive}\leq B_G.
\]
For protected policy head \(k\), a complete dependency graph and its local contracts yield
\[
\epsilon_{k,t}
=\frac{R}{(1-\gamma)^2}
\sum_{u\in V}c_{u,t}
\sum_{p:u\leadsto v_k}
\prod_{(a\to b)\in p}L_{b,a}.
\]
Within a fixed validated-skill epoch, the exponential-weights selector has the proved regret guarantee. Between epochs, admission and replacement are handled by the bounded-memory policy; the regret comparator resets to the pool available in that epoch.

## 4. Scope not established

This composition does not prove the correctness of a causal graph, coverage under unmodelled confounding, transfer beyond the held-out trajectory distribution, primitive-step bounds for arbitrary options, optimal memory allocation, global regret against a changing comparator, or machine unlearning. The phase theorems are not a Lean-checked theorem for a deployed RAIA system. A later implementation must establish that the declared finite models, support and propensity bounds, task semantics, dependency graph, local constants, and performance metrics describe its actual execution path.

## 5. Acceptance disposition

The extension adds assumption-indexed results for: finite-alphabet partial identification and model confidence sets; anytime-valid finite-model and predictable-randomization validation; finite-class trajectory skill evaluation and task comparison; a direct semi-MDP option transfer bound; version-aware contradictory-evidence handling; bounded-memory admission with provenance capacity; DAG-derived behavioural sensitivity; and fixed-epoch full-information regret.

These results close restricted mathematical subcases, not every programme-level obligation. Each phase status and result register must distinguish the paper proofs, exact finite fixtures, Lean-checked declarations, and broad open questions. Passing CI does not prove a theorem that is not encoded in the verification target.
