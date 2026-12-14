# Phase 06 — Extended Results: Bounded-Memory Admission, Dependency Stability, and Regret

**Scope:** This extension specifies a finite-registry admission rule, derives an execution-dependency bound for a finite DAG, and proves a full-information regret bound for a fixed validated-skill pool. It is not a guarantee for an arbitrary neural architecture. Every dependency, metric, local constant, and movement bound must be established for the selected system.

## 1. Learning state and separate storage budgets

Write
\[
\mathfrak R_t=(\theta_t,M_t,\mathcal K_t,G_t),
\]
where \(\theta_t\) is shared model state, \(M_t\) external memory, \(\mathcal K_t\) the active skill registry, and \(G_t\) provenance/dependency records. Let \(\mathcal P_t\subseteq\mathcal K_t\) be the protected subset.

Use two distinct capacity constraints:
\[
|\mathcal K_t|\leq C,\qquad g_t\leq B_G,
\]
where \(C\) is the active-skill capacity and \(B_G\) the provenance/tombstone archive capacity. Evicting an optional skill removes its active slot but must preserve the required lineage record in \(G_t\). Archive cost is not assumed to vanish when a skill leaves active memory.

A candidate \(k\) is admissible only after it has passed the Phase 04 evidence gate and Phase 05 skill-validation gate. Its active storage cost and any future tombstone/lineage cost must be included in feasibility checks.

## 2. A bounded-memory admission algorithm

Fix a deterministic priority score \(u(k)\) for optional skills and a deterministic tie-break on identifiers. Given a candidate \(k\notin\mathcal K_t\):

1. Reject or defer if either validation certificate is absent, expired, or scoped to another task key.
2. If the active registry has a free slot, insert only if both active and archive budgets remain feasible.
3. If the active registry is full, choose an optional victim
   \(v\in\mathcal K_t\setminus\mathcal P_t\) with minimum priority, using the fixed tie-break. If no optional victim exists, reject or defer.
4. Form
   \(\mathcal K_{t+1}=(\mathcal K_t\setminus\{v\})\cup\{k\}\),
   and add the required tombstone/lineage record for \(v\) to \(G_{t+1}\).
5. Commit only if \(|\mathcal K_{t+1}|\leq C\) and \(g_{t+1}\leq B_G\); otherwise reject or defer.

An update to a protected skill is a versioned modification, not an eviction, and its execution dependencies must enter the stability calculation below.

### Theorem 2.1 — Admission invariant

Suppose initially \(\mathcal P_0\subseteq\mathcal K_0\), \(|\mathcal K_0|\leq C\), and \(g_0\leq B_G\). If every admission follows the feasibility checks and a victim is chosen only from \(\mathcal K_t\setminus\mathcal P_t\), then every accepted update preserves
\[
\mathcal P_t\subseteq\mathcal K_t,\qquad
|\mathcal K_t|\leq C,\qquad
g_t\leq B_G.
\]

**Proof.** Rejection/defer leaves the state unchanged. An insertion into a free slot is admitted only after checking the capacity. During replacement, the removed victim is not protected, so every protected skill remains in the registry; insertion of one candidate leaves the cardinality unchanged. The archive feasibility test preserves \(g_t\leq B_G\). Induction over accepted updates proves the invariant. \(\square\)

### Proposition 2.2 — Capacity impossibility and safe refusal

If \(|\mathcal P_t|>C\), a one-slot-per-skill registry cannot retain every protected skill. If \(g_t=B_G\) and every further replacement requires a positive-size tombstone, no replacement can preserve the stated archive invariant.

**Proof.** Since \(\mathcal P_t\subseteq\mathcal K_t\) and \(|\mathcal K_t|\leq C\), necessarily \(|\mathcal P_t|\leq C\). A positive archive increment at the archive limit would violate \(g_{t+1}\leq B_G\). Thus refusal/defer is required. \(\square\)

The priority rule is feasible but is not proved optimal.

## 3. Dependency propagation through a finite DAG

Let \(G=(V,E)\) be a finite directed acyclic graph of execution dependencies. Each node \(v\) has a metric \(d_v\) on its output space. For the before/after outputs \(x_v,x'_v\), assume the local contract
\[
d_v(x_v,x'_v)
\leq c_v+\sum_{u\in\operatorname{Pa}(v)}
L_{v,u}d_u(x_u,x'_u),
\]
where \(L_{v,u}\geq0\), and \(c_v\geq0\) bounds the direct effect of local parameter changes. If node \(v\)'s local parameters are unchanged, take \(c_v=0\).

In a topological ordering define
\[
b_v=c_v+\sum_{u\in\operatorname{Pa}(v)}L_{v,u}b_u.
\]

### Theorem 3.1 — DAG dependency-propagation bound

For every node \(v\),
\[
d_v(x_v,x'_v)\leq b_v.
\]
Expanding the recurrence gives
\[
b_v=
\sum_{u\in V}c_u
\sum_{p:u\leadsto v}
\prod_{(a\to b)\in p}L_{b,a},
\]
where the inner sum is over directed paths, including the length-zero path when \(u=v\). If no changed node has a directed path to \(v\), then \(b_v=0\) and the node output is exactly unchanged.

**Proof.** Proceed in topological order. At a source node, the parent sum is empty, and the local contract gives \(d_v\leq c_v=b_v\). If the result holds for all parents of \(v\), then
\[
d_v\leq c_v+\sum_{u\in\operatorname{Pa}(v)}L_{v,u}d_u
\leq c_v+\sum_{u\in\operatorname{Pa}(v)}L_{v,u}b_u=b_v.
\]
Induction proves the first claim. Repeated substitution into the acyclic recurrence expands each direct perturbation \(c_u\) once for every directed path from \(u\) to \(v\), multiplied by the edge-constant product on that path. If there is no path from any changed node to \(v\), all terms are zero. \(\square\)

This is a sufficient upper bound and can be conservative. It is valid only if the dependency graph includes every component capable of affecting the protected output, including shared parameters, routing, memory reads, caches, tools, and downstream calls.

### Corollary 3.2 — Return sensitivity of a protected policy head

Suppose node \(v_k\) produces a stationary policy, with metric
\[
d_{v_k}(\pi,\pi')=\sup_s
d_{\rm TV}(\pi(\cdot\mid s),\pi'(\cdot\mid s)).
\]
In a fixed finite discounted MDP with rewards in \([0,R]\), if the policy metric is at most \(\delta\), then
\[
|J^\pi-J^{\pi'}|\leq\frac{R}{(1-\gamma)^2}\delta.
\]

**Proof.** At each state, the reward expectation difference is at most \(R\delta\), by the bounded-expectation inequality for total variation. Convexity of total variation gives the same \(\delta\) bound on the policy-averaged transition distributions. Applying the fixed-policy simulation argument yields
\[
\frac{R\delta}{1-\gamma}
+\frac{\gamma R\delta}{(1-\gamma)^2}
=\frac{R\delta}{(1-\gamma)^2}.
\]
\(\square\)

Combining Theorem 3.1 and Corollary 3.2 gives a one-update behavioural-drift certificate
\[
\epsilon_{k,t}=
\frac{R}{(1-\gamma)^2}
\sum_{u\in V}c_{u,t}
\sum_{p:u\leadsto v_k}
\prod_{(a\to b)\in p}L_{b,a}.
\]
The local constants and parameter movement terms \(c_{u,t}\) must be verified; they are not supplied by the abstract graph theorem.

### Feed-forward network subcase

For \(x_\ell=\sigma(W_\ell x_{\ell-1}+b_\ell)\), assume \(\sigma\) is 1-Lipschitz, \(\|W_\ell\|_2,\|W'_\ell\|_2\leq M_\ell\), and \(\|x_{\ell-1}\|_2\leq B_{\ell-1}\). Then
\[
\|x'_\ell-x_\ell\|_2
\leq M_\ell\|x'_{\ell-1}-x_{\ell-1}\|_2
+B_{\ell-1}\|W'_\ell-W_\ell\|_2
+\|b'_\ell-b_\ell\|_2.
\]
Iteration yields
\[
\|x'_L-x_L\|_2
\leq\sum_{\ell=1}^{L}
\left(\prod_{j=\ell+1}^{L}M_j\right)
\left(B_{\ell-1}\|\Delta W_\ell\|_2+\|\Delta b_\ell\|_2\right).
\]
This is a representation-space bound. A policy guarantee additionally requires a proved Lipschitz map from the output-head norm to the action-distribution TV metric. Shared dense layers generally create paths to multiple heads; exact isolation requires no dependency path in the complete execution graph.

## 4. Algorithm-specific regret for a fixed validated-skill pool

Within one evaluation epoch, fix a nonempty pool of \(K\leq C\) validated skills and do not change it until the epoch ends. Assume full-information feedback: after each round \(t\), all losses \(\ell_{t,k}\in[0,1]\) are observed.

Initialize \(w_{1,k}=1\), and for learning rate \(\eta>0\), choose
\[
p_{t,k}=\frac{w_{t,k}}{\sum_jw_{t,j}},\qquad
\widehat\ell_t=\sum_kp_{t,k}\ell_{t,k},\qquad
w_{t+1,k}=w_{t,k}e^{-\eta\ell_{t,k}}.
\]
The selector samples a skill according to \(p_t\); \(\widehat\ell_t\) is its conditional expected loss. Let \(L_{T,k}=\sum_{t=1}^T\ell_{t,k}\).

### Theorem 4.1 — Hedge regret for a fixed validated pool

For every loss sequence in \([0,1]^K\),
\[
\sum_{t=1}^T\widehat\ell_t-\min_kL_{T,k}
\leq\frac{\log K}{\eta}+\frac{\eta T}{8}.
\]
For \(K>1\), choosing \(\eta=\sqrt{8\log K/T}\) gives
\[
\operatorname{Reg}_T\leq\sqrt{\frac{T\log K}{2}}.
\]
For \(K=1\), regret is zero.

**Proof.** Let \(W_t=\sum_kw_{t,k}\). Keeping the weight of a best fixed skill gives
\(W_{T+1}\geq\exp(-\eta\min_kL_{T,k})\).
By Hoeffding's lemma for a random variable in \([0,1]\),
\[
\log\frac{W_{t+1}}{W_t}
=\log\sum_kp_{t,k}e^{-\eta\ell_{t,k}}
\leq-\eta\widehat\ell_t+\frac{\eta^2}{8}.
\]
Summing over \(t\), using \(W_1=K\), and combining upper and lower bounds on \(W_{T+1}\) yields the first inequality. Substitution of the stated learning rate gives the second. \(\square\)

If pool changes occur only between epochs \(e=1,\ldots,E\), reset Hedge at each epoch. For pool sizes \(K_e\leq C\) and horizons \(T_e\), the sum of epoch regrets is at most
\[
\sum_{e=1}^E\sqrt{\frac{T_e\log K_e}{2}},
\]
with zero contribution if \(K_e=1\). The comparator is the best skill within each epoch. This is not a global-comparator guarantee for a changing pool and does not cover bandit feedback.

## 5. Stability–plasticity accounting

Use one declared aggregate utility \(U\), or a fixed nonnegative weighted combination of metrics on predeclared comparable tasks. Let \(g_t\geq0\) be a certified lower bound on the gain from an accepted capability. For protected skills, let \(q_k\geq0\), \(\sum_{k\in\mathcal P}q_k=1\), and let \(\epsilon_{k,t}\) be the dependency-derived behavioural-drift bound. Assume the utility contract accounts for all interactions so that
\[
U_{t+1}-U_t\geq
g_t-\sum_{k\in\mathcal P}q_k\epsilon_{k,t}.
\]

### Theorem 5.1 — Cumulative stability–plasticity bound

Under the preceding per-update contract,
\[
U_T-U_0\geq
\sum_{t=0}^{T-1}g_t-
\sum_{t=0}^{T-1}\sum_{k\in\mathcal P}q_k\epsilon_{k,t}.
\]

**Proof.** Sum the per-update inequality over \(t\). The utility increments telescope to \(U_T-U_0\). \(\square\)

This theorem depends on valid gain certificates and valid drift bounds. Record retention alone does not imply behavioural retention.

## 6. Unified bounded-update contract

Before an update is committed, require: (i) a Phase 04 causal certificate valid for the exact lesson key; (ii) a Phase 05 target-task evaluation/transfer interval with positive lower endpoint; (iii) active-registry and provenance-archive feasibility; (iv) complete dependency accounting and derived drift bounds for every protected policy head; and (v) the fixed-pool Hedge rule within each declared epoch.

If Phase 04 and Phase 05 coverage events have failure probabilities \(\alpha_{04}\) and \(\alpha_{05}\), their intersection has probability at least \(1-\alpha_{04}-\alpha_{05}\) by the union bound. Independence is not required for this last step, but each component validity argument must remain valid under the actual data-selection procedure. Deterministic registry and regret inequalities are conditional on their own premises.

## 7. Boundaries and references

The admission score is not optimality-certified. Hedge requires full feedback for every active skill and a fixed pool within an epoch. Changing pools only receive an epoch-wise comparator guarantee. The dependency theorem requires complete dependency coverage, valid local metrics/constants, and certified parameter movements. It does not establish these premises for a trained neural system.

References:
- Freund, Y., and Schapire, R. E. (1997). “A Decision-Theoretic Generalization of On-Line Learning and an Application to Boosting.” *Journal of Computer and System Sciences* 55(1), 119–139. [DOI 10.1006/jcss.1997.1504](https://doi.org/10.1006/jcss.1997.1504).
- Cesa-Bianchi, N., and Lugosi, G. (2006). *Prediction, Learning, and Games*. Cambridge University Press.
- Howard, S. R., Ramdas, A., McAuliffe, J., and Sekhon, J. (2021). “Time-uniform, nonparametric, nonasymptotic confidence sequences.” *Annals of Statistics* 49(2), 1055–1080. [DOI 10.1214/20-AOS1991](https://doi.org/10.1214/20-AOS1991).
- Sutton, R. S., Precup, D., and Singh, S. (1999). “Between MDPs and semi-MDPs: A framework for temporal abstraction in reinforcement learning.” *Artificial Intelligence* 112(1–2), 181–211. [DOI 10.1016/S0004-3702(99)00052-1](https://doi.org/10.1016/S0004-3702(99)00052-1).
