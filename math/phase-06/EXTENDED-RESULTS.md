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


---

# 7. Tracking validated skills under nonstationary task losses

The preceding fixed-pool Hedge result compares against one fixed skill. A changing task distribution can make the best validated skill change over time. The following fixed-share rule retains only \(O(C)\) selector weights and compares against any skill sequence with a declared switch count.

## 7.1 Online protocol and fixed-share update

Fix one evaluation epoch with a nonempty active pool
\[
\mathcal K=\{1,\ldots,K\},\qquad 1\leq K\leq C.
\]
At round \(t\), the learner chooses a distribution \(p_t\) using only previous feedback, selects a skill, and then receives the full loss vector
\[
\ell_t=(\ell_{t,1},\ldots,\ell_{t,K})\in[0,1]^K.
\]
The full-information feedback assumption is explicit.

For \(K\geq2\), choose a share parameter \(q\in[0,1]\) and learning rate \(\eta>0\). Initialize \(w_{1,k}=1/K\), and let
\[
p_{t,k}=\frac{w_{t,k}}{\sum_jw_{t,j}},\qquad
v_{t,k}=w_{t,k}e^{-\eta\ell_{t,k}}.
\]
After observing all losses, update
\[
w_{t+1,k}
=(1-q)v_{t,k}
+\frac{q}{K-1}\sum_{j\ne k}v_{t,j}.
\]
The update allocates \(1-q\) of each path weight to staying with its current skill and \(q\) to switching uniformly to a different active skill. To implement the transition in \(O(K)\) arithmetic, first compute \(V_t=\sum_jv_{t,j}\), then use
\[
w_{t+1,k}=(1-q)v_{t,k}+\frac{q}{K-1}(V_t-v_{t,k}).
\]
It requires \(K\) weights and \(O(K)\) arithmetic per round. If \(K=1\), the single skill is selected and regret is zero.

For a comparator sequence \(u_{1:T}\in\mathcal K^T\), define its number of switches
\[
S(u)=\sum_{t=2}^T\mathbf 1\{u_t\ne u_{t-1}\}.
\]
The learner's expected loss conditional on the revealed loss vectors is
\(L_{\rm alg}=\sum_{t=1}^T\sum_kp_{t,k}\ell_{t,k}\), and the comparator loss is
\(L(u)=\sum_{t=1}^T\ell_{t,u_t}\).

## 7.2 Theorem — Fixed-share tracking regret

For \(K\geq2\), any \(q\in(0,1)\), any \(\eta>0\), and every comparator sequence with \(S=S(u)\) switches,
\[
L_{\rm alg}-L(u)
\leq
\frac{
\log K+(T-1-S)\log\frac1{1-q}
+S\log\frac{K-1}{q}
}{\eta}
+\frac{\eta T}{8}.
\]
For \(S=0\), take \(q=0\), in which case the same statement reduces to the ordinary Hedge fixed-comparator bound.

**Proof.** Consider the finite family of all skill paths \(k_{1:T}\in\mathcal K^T\) with prior
\[
\Pr(k_1,\ldots,k_T)
=\frac1K\prod_{t=2}^T
\begin{cases}
1-q,&k_t=k_{t-1},\\
q/(K-1),&k_t\ne k_{t-1}.
\end{cases}
\]
The fixed-share recursion above is exactly the marginal-weight recursion of exponential weights over these paths. Let \(W_{T+1}\) be the total unnormalised path weight after all losses. Hoeffding's lemma for a random variable in \([0,1]\) gives
\[
\log\frac{W_{t+1}}{W_t}
\leq-\eta\sum_kp_{t,k}\ell_{t,k}+\frac{\eta^2}{8}.
\]
Summing over \(t\), with \(W_1=1\), yields
\[
\log W_{T+1}\leq-\eta L_{\rm alg}+\frac{\eta^2T}{8}.
\]
The particular comparator path \(u_{1:T}\) contributes its prior mass times \(e^{-\eta L(u)}\) to the total path weight. Hence
\[
\log W_{T+1}
\geq
-\log K-(T-1-S)\log\frac1{1-q}
-S\log\frac{K-1}{q}
-\eta L(u).
\]
Combining the upper and lower bounds and rearranging proves the theorem. \(\square\)

For \(T\geq2\) and a known switch budget \(S\in\{0,\ldots,T-1\}\), use \(q=S/(T-1)\). The boundary cases have their natural path-supported updates: \(q=0\) is ordinary Hedge for \(S=0\), and \(q=1\) permits only paths that switch at every transition when \(S=T-1\). Interpret the term \(0\log((T-1)/0)\) by its continuous limit \(0\). Define
\[
A(K,T,S)
=\log K
+(T-1-S)\log\frac{T-1}{T-1-S}
+S\log\frac{(K-1)(T-1)}{S},
\]
where a zero switch term is also interpreted as zero. For \(T=1\), only \(S=0\) is possible and set \(A(K,1,0)=\log K\). Choosing
\[
\eta=\sqrt{\frac{8A(K,T,S)}{T}}
\]
gives the explicit tracking guarantee
\[
L_{\rm alg}-L(u)
\leq\sqrt{\frac{T\,A(K,T,S)}{2}}.
\]
Thus memory capacity enters through \(K\leq C\), with a leading complexity term \(\log C\), while nonstationarity enters through the switch-complexity terms involving \(S\) and \(T\).

## 7.3 Pool replacement between epochs and the memory-approximation term

Suppose the registry is changed only between epochs \(e=1,\ldots,E\). In epoch \(e\), the active pool \(\mathcal K_e\) is fixed, \(K_e=|\mathcal K_e|\leq C\), and the fixed-share weights are reset. Let \(T_e\) be the epoch horizon and \(S_e\) the number of switches in a comparator sequence that remains inside \(\mathcal K_e\). Then
\[
\sum_{e=1}^E L_{{\rm alg},e}
-\sum_{e=1}^E L(u_e)
\leq
\sum_{e=1}^E
\sqrt{\frac{T_eA(K_e,T_e,S_e)}{2}}.
\]

For comparison with a broader skill catalogue \(\mathcal U\), let
\(u_{e,t}\in\mathcal U\) be a comparator path and choose any projection
\(\varphi_e:\mathcal U\to\mathcal K_e\). Define its projected switch count
\[
S_e^\varphi
=\sum_{t=2}^{T_e}
\mathbf 1\{\varphi_e(u_{e,t})\ne\varphi_e(u_{e,t-1})\}
\]
and its registry approximation cost
\[
\Delta_e^\varphi
=\sum_{t=1}^{T_e}
\max\{0,\ell_{e,t,\varphi_e(u_{e,t})}
-\ell_{e,t,u_{e,t}}\}.
\]
Applying the tracking theorem to the projected path and adding the per-round loss difference yields
\[
\sum_eL_{{\rm alg},e}-\sum_eL(u_e)
\leq
\sum_e\sqrt{\frac{T_eA(K_e,T_e,S_e^\varphi)}{2}}
+\sum_e\Delta_e^\varphi.
\]
The first term is the online selection regret inside the active memory. The second is the explicit cost of not retaining the comparator's exact skill. If the active pools contain every comparator skill, choose identity projections and \(\Delta_e^\varphi=0\). A small regret bound against the active pool alone does not imply a small regret bound against skills that the registry cannot represent.

## 7.4 Proposition — a capacity lower bound

Suppose an epoch starts with a fixed active registry \(\mathcal K\) of size at most \(C\), no new skill can be loaded during the epoch, and the global catalogue \(\mathcal U\) has more than \(C\) distinct single-slot skills. For any registry-selection rule made before the loss sequence is known, there is a loss sequence for which every active skill has loss one on every round while some omitted skill has loss zero on every round. The regret relative to that omitted skill is \(T\).

**Proof.** Since \(|\mathcal U|>|\mathcal K|\), choose \(u^\star\in\mathcal U\setminus\mathcal K\). Define \(\ell_{t,k}=1\) for all \(k\in\mathcal K\) and \(\ell_{t,u^\star}=0\) for every \(t\). Any distribution over the active registry incurs loss one each round, for cumulative loss \(T\), while the omitted comparator incurs zero. \(\square\)

This lower bound is specific to the slot-count and no-mid-epoch-loading model. Compression, shared representations, recomputation, external storage, or retrieval during an epoch change the capacity model and require their own memory-cost and fidelity guarantees. It proves that a regret–capacity theorem needs either a comparator restricted to representable skills or an explicit approximation term such as \(\Delta^\varphi\).

## 7.5 Bandit-feedback alternative

When only the selected skill's loss is observed, the full-information fixed-share theorem cannot be reused. For a non-anticipating adversary whose round loss vector is chosen before the arm is sampled, a fixed-pool Exp3 alternative is available. For \(K\geq2\), let \(q_{t,k}=w_{t,k}/\sum_jw_{t,j}\), choose exploration \(\gamma=K\eta\leq1/2\), and sample from
\[
p_{t,k}=(1-\gamma)q_{t,k}+\frac{\gamma}{K}.
\]
After observing only \(\ell_{t,I_t}\), form
\[
\widehat\ell_{t,k}
=\frac{\ell_{t,I_t}\mathbf 1\{I_t=k\}}{p_{t,k}},
\qquad
w_{t+1,k}=w_{t,k}e^{-\eta\widehat\ell_{t,k}}.
\]
The estimator is conditionally unbiased and \(\eta\widehat\ell_{t,k}\leq1\).

### Theorem 7.5 — Expected Exp3 regret against the best fixed active skill

For \(T\geq 4K\log K/(2e-1)\), choose
\[
\eta=\sqrt{\frac{\log K}{(2e-1)KT}},
\qquad \gamma=K\eta.
\]
Then, for losses in \([0,1]\), the expected regret against the best fixed skill in the active pool satisfies
\[
\mathbb E[L_{\rm alg}]
-\min_{k\in\mathcal K}\sum_{t=1}^T\ell_{t,k}
\leq 2\sqrt{(2e-1)KT\log K}.
\]

**Proof.** Since \(\eta\widehat\ell_{t,k}\in[0,1]\),
\(e^{-x}\leq1-x+(e-1)x^2\) on the relevant interval. The standard exponential-weights potential calculation and the lower bound \(W_{T+1}\geq K^{-1}e^{-\eta\sum_t\widehat\ell_{t,k}}\) give, for each fixed comparator \(k\),
\[
\mathbb E[L_{\rm alg}]-L_k
\leq\frac{\log K}{\eta}
+\frac{(e-1)\eta KT}{1-\gamma}
+\gamma T.
\]
Here the variance term follows from
\(p_{t,k}\geq(1-\gamma)q_{t,k}\) and
\(\ell_{t,k}\in[0,1]\); the final term is the exploration cost. Since \(\gamma\leq1/2\), the right-hand side is at most
\[
\frac{\log K}{\eta}+(2e-1)\eta KT.
\]
Substituting the stated \(\eta\) makes the two terms equal and yields the displayed result. \(\square\)

Exp3 uses \(O(K)\) weights and only the chosen skill's feedback, but the theorem is against a fixed comparator, not a switching comparator. A bandit tracking guarantee requires an additional switching-aware bandit algorithm and is not silently inferred from this fixed-comparator theorem.

# 8. Capacity-aware admission, obsolescence, and protected behaviour

A complete bounded-memory update rule combines the validation and retention certificates rather than treating registry insertion as evidence of improvement.

For a new candidate skill \(k\), permit admission only when:
1. the Phase 04 causal/evidence certificate and Phase 05 target-task validation certificate refer to the same declared task, population, outcome scale, horizon, and model version;
2. the validation lower bound for its gain over the declared baseline or optional victim is strictly positive;
3. the active registry has a free slot, or a victim \(v\notin\mathcal P\) can be chosen;
4. the provenance archive can retain the victim's required lineage/tombstone; and
5. the cumulative protected-behaviour drift charge remains within its predeclared budget.

If an optional victim is replaced, use a common aggregate utility and a confidence interval for the candidate-minus-victim gain. Commit only if its lower endpoint is positive after subtracting any certified retention/interaction cost. If the interval crosses zero, defer or abstain. If the archive is full, refuse the replacement rather than silently discarding provenance. These conditions preserve the protected-set invariant and make the new capability gain a certified input to the stability--plasticity accounting theorem.

A changing loss sequence models skill obsolescence: the best comparator skill may switch as the task distribution changes. The fixed-share tracking theorem pays explicitly for those switches. If the environment changes so often that \(S\) is of order \(T\), the bound need not be sublinear; no theorem here promises tracking of an arbitrary per-round best skill at sublinear cost.

For protected skill \(k\), if its execution-dependency DAG is fixed and every local update movement is certified, the path-sum theorem gives a per-update policy-head perturbation \(\delta_{k,t}\). If the resulting policy-TV drift implies performance drift at most \(\epsilon_{k,t}\), then
\[
|J_D(k,T)-J_D(k,0)|
\leq\sum_{t=0}^{T-1}\epsilon_{k,t}.
\]
In particular, if the update controller enforces
\(\sum_{t\geq0}\epsilon_{k,t}\leq B_k<\infty\), then the protected-skill performance remains within \(B_k\) of its initial value for every finite time. This is a sufficient stability budget; it does not follow from unchanged registry records.

# 9. Phase 06 integrated stability--plasticity/regret result

Let \(C\) be the active registry capacity, \(B_G\) the separate provenance-archive capacity, and let each active epoch have \(K_e\leq C\) skills. Suppose the admitted pool is Phase 04/05 certified, every accepted update preserves the two storage invariants, and every protected skill has a justified per-update performance-drift bound. Then, for any full-information epoch comparator sequence with \(S_e\) switches, the cumulative selector regret is bounded by
\[
\mathcal R_T
\leq\sum_e\sqrt{\frac{T_eA(K_e,T_e,S_e)}{2}}
+\sum_e\Delta_e^\varphi.
\]
If the aggregate validated capability gain lower bound is \(G_T\), and the weighted protected-drift budget is \(E_T\), the stability--plasticity inequality gives
\[
U_T-U_0\geq G_T-E_T.
\]
The combined statement therefore exposes three independent quantities: statistical acceptance error from Phases 04/05, online selection regret controlled by \(C,T,S\) and registry approximation, and protected behavioural degradation controlled by the cumulative drift budget. None can be substituted for another.

## 10. Phase 06 impossibility boundaries

- If more than \(C\) distinct skills each require their own active slot, a capacity-\(C\) registry cannot retain all of them.
- If a comparator skill is omitted from a fixed epoch and no reload is allowed, regret against that skill can be \(T\).
- If the comparator changes on every round, \(S=T-1\) and the tracking term can be linear in \(T\).
- If a protected skill depends on a shared parameter that is changed by another skill's update, record preservation does not imply behavioural preservation.
- If the complete dependency graph is unknown or omits a mutable execution path, a path-sum drift certificate is not valid.
- If feedback is bandit, a full-information tracking bound is not valid; use a bandit algorithm such as the fixed-comparator Exp3 alternative above, or prove a switching-aware bandit result.
- If validation distributions or reward scales change, evidence keys must change and old confidence intervals cannot be reused without an explicit transport argument.

## References added for this extension

- Herbster, M., and Warmuth, M. K. (1998). “Tracking the Best Expert.” *Machine Learning*, 32, 151–178. DOI: https://doi.org/10.1023/A:1007424614876.
- Auer, P., Cesa-Bianchi, N., Freund, Y., and Schapire, R. E. (2002). “The nonstochastic multiarmed bandit problem.” *SIAM Journal on Computing*, 32(1), 48–77. DOI: https://doi.org/10.1137/S0097539701398375.
- Cesa-Bianchi, N., and Lugosi, G. (2006). *Prediction, Learning, and Games*. Cambridge University Press.
- Freund, Y., and Schapire, R. E. (1997). “A Decision-Theoretic Generalization of On-Line Learning and an Application to Boosting.” *Journal of Computer and System Sciences*, 55(1), 119–139. DOI: https://doi.org/10.1006/jcss.1997.1504.


---

# 11. Availability-aware skill selection (sleeping skills)

The fixed-share theorem assumes a fixed active pool during an epoch. In RAIA, a skill can be unavailable because its applicability domain does not cover the current task/context, its validation has expired, or it is temporarily disabled. Let the global finite validated catalogue be \(\mathcal U\), with \(|\mathcal U|=N\). At each round, the known availability set is
\[
\varnothing\ne A_t\subseteq\mathcal U,\qquad |A_t|\leq C_{\rm slots}.
\]
A permanently available safe fallback skill is included in \(\mathcal U\), so the learner always has at least one admissible action. The online learner may select only a skill in \(A_t\), and full loss feedback is assumed for all skills in \(A_t\).

Partition \(\{1,\ldots,T\}\) into maximal consecutive segments \(I_e\) on which the complete availability set is constant:
\[
A_t=A_e\quad(t\in I_e),\qquad |I_e|=T_e.
\]
Within each segment reset fixed-share and run it only over \(A_e\), so \(K_e=|A_e|\). A comparator path \(u_t\) must satisfy \(u_t\in A_t\) at each round. Let \(S_e\) count its switches inside segment \(I_e\).

### Theorem 11.1 — Availability-segmented tracking bound

Under the preceding model, if the segment learner uses the fixed-share update on \(A_e\), then for every comparator path satisfying \(u_t\in A_t\),
\[
L_{\rm alg}-L(u)
\leq
\sum_{e=1}^{E}
\sqrt{\frac{T_e A(K_e,T_e,S_e)}{2}},
\]
with zero contribution whenever \(K_e=1\).

**Proof.** On a segment \(I_e\), the availability set is fixed and nonempty. The restriction of the comparator path to that segment lies entirely in \(A_e\), and its number of within-segment switches is \(S_e\). Apply the fixed-share tracking theorem to that segment. The learner resets at each boundary, so its total loss and the comparator's total loss are sums of their segment losses. Summing the per-segment inequalities gives the result. \(\square\)

This is a valid, conservative reduction from changing availability to fixed-pool epochs. It is not the strongest general sleeping-experts/specialist guarantee: if the availability set changes every round, then \(E=T\), and the sum of per-segment bounds can be linear. A specialised sleeping-experts algorithm can compete with each expert only on the rounds when it is awake; that benchmark and its feedback/availability assumptions are different. The present theorem uses the stronger path requirement \(u_t\in A_t\) at every round and explicitly exposes the reset cost. The system must not choose an unavailable skill just to preserve a comparator path.

If a target task lies outside every active skill's certified applicability domain, the always-available safe fallback is selected, the system abstains from capability transfer, and no positive transfer claim is made.

# 12. Weighted memory capacity and a capacity-dependent regret bound

The earlier registry theorem measures capacity in one-slot skills. A storage implementation should also account for unequal skill sizes and the selector metadata needed to retain their weights.

Let \(m_k>0\) be the memory cost of storing skill \(k\), in a declared unit (bytes, tokens, or fixed storage quanta), and let \(b_{\rm sel}\geq0\) be the per-skill selector/registry metadata cost. Let \(C_{\rm mem}\) be the total active storage budget. Feasibility requires
\[
\sum_{k\in\mathcal K_t}(m_k+b_{\rm sel})\leq C_{\rm mem}.
\]
The separate provenance archive still has its own budget \(B_G\); active skill costs are not silently transferred into the archive budget.

Assume a strictly positive lower bound
\[
m_k\geq m_{\min}>0
\]
for every admitted skill. Then the maximum representable active-set cardinality is
\[
K_{\max}
=\left\lfloor\frac{C_{\rm mem}}{m_{\min}+b_{\rm sel}}\right\rfloor.
\]
The admission algorithm chooses an optional victim only when
\[
\sum_{j\in\mathcal K_t\setminus\{v\}}
(m_j+b_{\rm sel})+(m_k+b_{\rm sel})
\leq C_{\rm mem}
\]
and the provenance update remains within \(B_G\). If no such victim exists, it rejects or defers the candidate.

### Corollary 12.1 — Regret under weighted storage capacity

For a fixed validated active pool of size \(K\leq K_{\max}\), the full-information fixed-share bound is
\[
\operatorname{Regret}_T(u)
\leq \sqrt{\frac{T A(K,T,S)}{2}}
\leq \sqrt{\frac{T A(K_{\max},T,S)}{2}},
\]
whenever \(K_{\max}\geq1\), using the same boundary conventions for \(S\) and \(T\). Thus the active storage budget appears explicitly through
\[
\log K_{\max}
\leq
\log\!\left(
\frac{C_{\rm mem}}{m_{\min}+b_{\rm sel}}
\right)
\]
up to the integer floor, while comparator nonstationarity enters through \(S\).

**Proof.** The storage-feasibility inequality and the lower bound on each stored skill's cost imply \(K\leq K_{\max}\). The function \(A(K,T,S)\) is non-decreasing in \(K\geq1\) for fixed \(T,S\), because both \(\log K\) and, for \(S>0\), \(\log(K-1)\) are non-decreasing. Substitute the cardinality bound into the fixed-share regret theorem. \(\square\)

### Proposition 12.2 — Weighted-capacity lower bound

Suppose \(K_{\max}\geq1\), the active pool is fixed during an epoch, no skill can be loaded mid-epoch, and the global catalogue contains at least \(K_{\max}+1\) distinct skills each with cost exactly \(m_{\min}+b_{\rm sel}\). For any registry chosen before the loss sequence is known, there is a loss sequence for which every resident skill has loss one on every round and one omitted skill has loss zero on every round. The regret against that omitted skill is \(T\).

**Proof.** At most \(K_{\max}\) catalogue skills can be resident under the storage budget, so choose an omitted skill \(u^\star\). Assign loss one to every resident skill and loss zero to \(u^\star\) on all \(T\) rounds. Any mixture over the active registry incurs loss \(T\), whereas the omitted skill incurs zero. \(\square\)

This result captures only active storage and per-skill metadata. It does not model compressed encodings, shared sub-representations, retrieval latency, external storage bandwidth, quantization error, or reconstruction fidelity. A compressed-memory theorem must add those costs and bound how compression changes each skill's loss; a byte count alone does not certify behavioural fidelity.

## 12.1 Relation to cost-budgeted expert advice

A related but distinct literature studies a per-round budget on which experts may be queried, rather than a persistent memory budget on which skills may be stored. Amin, Kale, Tesauro, and Turaga (2015) prove upper and lower bounds for budgeted prediction with expert advice, including \(O(\sqrt{(C/B)\log(N)T})\) regret and an \(\Omega(\sqrt{(C/B)T})\) lower bound for that query-budget model. This is not the same model as RAIA's persistent registry and provenance archive, so those rates are not transferred to the present theorem. It is relevant prior art for a future implementation that must pay computation or query cost to evaluate skills.

## 12.2 Availability and weighted memory as separate constraints

The availability-segmented theorem constrains which skills may be selected at each time. The weighted storage theorem constrains which skills may be resident at all. These constraints are different:
- a skill can be resident but unavailable on the current task;
- a skill can be scientifically applicable but absent from the active registry due to storage capacity;
- a skill can be available and resident but not positively validated for transfer.

The first case is handled by \(A_t\); the second incurs the registry-projection loss \(\Delta^\varphi\); the third is handled by the validation gate and abstention. A bound that omits any of these distinctions is not a valid capacity/availability guarantee.

## References added for this extension

- Cortes, C., DeSalvo, G., Gentile, C., Mohri, M., and Yang, S. (2019). “Online Learning with Sleeping Experts and Feedback Graphs.” *Proceedings of the 36th International Conference on Machine Learning*, Proceedings of Machine Learning Research, vol. 97, pp. 1370–1378. https://proceedings.mlr.press/v97/cortes19a.html.
- Amin, K., Kale, S., Tesauro, G., and Turaga, D. S. (2015). “Budgeted Prediction with Expert Advice.” *Proceedings of the 29th AAAI Conference on Artificial Intelligence*, pp. 2490–2496. DOI: https://doi.org/10.1609/aaai.v29i1.9621.
