# Phase 06 — Bounded-Memory Continual Improvement Theorem

**Result ID:** P06-21  
**Status:** Restricted mathematical theorem proved on paper; Lean checks only the generic telescoping consequence; exact finite fixture added separately. No novelty claim is made.

## 1. Why this result is needed

The earlier Phase 06 package established registry admission, capacity invariants, conditional behavioural sensitivity, and selector regret. Those results did not specify a parameter-learning update whose own optimization regret is proved. In particular, admitting an already validated skill is not the same as learning or refining a capability from experience.

This result combines four distinct quantities:

1. Per-skill parameter-learning regret.
2. Selection regret among the active skills.
3. The approximation loss caused by skills omitted from bounded memory.
4. Degradation of other protected skills caused by movement in shared parameters.

The theorem is deliberately restricted to a fixed target-task distribution, strongly-convex per-skill risks, stochastic subgradients, and full-information feedback over the active registry. It is not a theorem for arbitrary neural networks, arbitrary task drift, or ordinary bandit interaction.

## 2. Model and definitions

### 2.1 Eligible skills and the active registry

Fix one target task distribution \(D\). Let \(\mathcal K_{\mathrm{elig}}\) be a finite, nonempty catalogue of skills whose applicability to \(D\) has already been accepted under the Phase 05 transfer contract.

The active registry is a nonempty subset
\[
M\subseteq\mathcal K_{\mathrm{elig}},\qquad K=|M|\geq1.
\]
Let \(P\subseteq M\) be the protected subset. In the one-slot-per-skill model, \(|M|\leq C\).

Let \(B_{\mathrm{tot}}\) be the total memory budget, \(B_{\mathrm{fix}}\) the reserved shared-core and update-workspace budget, and \(m_k>0\) the active memory cost of skill \(k\). The skill cost includes the current policy parameter, optimizer state, selector metadata, validation state, and required active lineage data. The separate provenance/tombstone archive has budget \(B_G\). A transition is admissible only if both budgets remain feasible:
\[
B_{\mathrm{fix}}+\sum_{k\in M}m_k\leq B_{\mathrm{tot}},
\qquad
g_t\leq B_G.
\]
If \(m_k\geq m_{\min}>0\) for every active skill, then
\[
K\leq K_{\max}:=
\left\lfloor\frac{B_{\mathrm{tot}}-B_{\mathrm{fix}}}{m_{\min}}\right\rfloor.
\]
The reserved workspace includes any shadow candidate used during refinement; it is not free memory. The active cost does not replace the separate archive budget.

### 2.2 Skill-specific stochastic risks

For each \(k\in\mathcal K_{\mathrm{elig}}\), let \(W_k\subseteq\mathbb R^{d_k}\) be nonempty, compact, and convex. A parameter \(w\in W_k\) determines a skill in the declared policy parameterization. Let
\[
\ell_k:W_k\times\mathcal Z\to[0,1],
\qquad
F_k(w):=\mathbb E_{Z\sim D}[\ell_k(w;Z)].
\]
The same target distribution \(D\) and bounded loss scale are used for every eligible skill. Assume \(F_k\) is \(\mu_k\)-strongly convex on \(W_k\), with \(\mu_k>0\), and let
\[
w_k^\star\in\arg\min_{w\in W_k}F_k(w),
\qquad
F_k^\star:=F_k(w_k^\star).
\]

At round \(t\), skill \(k\in M\) has pre-update parameter \(w_{t,k}\). Its stochastic subgradient \(g_{t,k}\) satisfies, for a filtration \(\mathcal F_t\) containing the preceding history and current parameter,
\[
\mathbb E[g_{t,k}\mid\mathcal F_t]\in\partial F_k(w_{t,k}),
\qquad
\mathbb E[\|g_{t,k}\|^2\mid\mathcal F_t]\leq G_k^2.
\]
The per-skill projected update is
\[
w_{t+1,k}
=
\Pi_{W_k}\left(w_{t,k}-\frac{1}{\mu_k t}g_{t,k}\right).
\]
For selection, the algorithm observes after each round the complete active loss vector
\[
\ell_{t,k}\in[0,1],
\qquad
\mathbb E[\ell_{t,k}\mid\mathcal F_t]=F_k(w_{t,k})
\quad(k\in M).
\]
This is a full-information assumption: every active skill's loss is available at each round, not merely the loss of the selected skill. The theorem does not derive counterfactual feedback availability from an interactive environment.

### 2.3 Skill selection and the memory approximation gap

The selector uses Hedge:
\[
p_{t,k}=\frac{v_{t,k}}{\sum_{j\in M}v_{t,j}},
\qquad
v_{1,k}=1,
\qquad
v_{t+1,k}=v_{t,k}e^{-\eta\ell_{t,k}}.
\]
The selector's conditional expected round loss is \(\sum_{k\in M}p_{t,k}\ell_{t,k}\). Define
\[
\bar L_T:=\frac1T\sum_{t=1}^T\sum_{k\in M}p_{t,k}\ell_{t,k}.
\]

The best population risk represented in active memory and the best one in the full eligible catalogue are
\[
F_M^\star:=\min_{k\in M}F_k^\star,
\qquad
F_{\mathrm{all}}^\star:=
\min_{k\in\mathcal K_{\mathrm{elig}}}F_k^\star.
\]
The memory approximation gap is
\[
A_{\mathrm{mem}}(M):=F_M^\star-F_{\mathrm{all}}^\star\geq0.
\]
Capacity bounds the number of stored skills, but does not by itself bound this approximation gap.

Let \(F_{\mathrm{base}}\) be the baseline/fallback risk on the same target distribution, and define
\[
\Delta:=F_{\mathrm{base}}-F_{\mathrm{all}}^\star.
\]
Thus \(\Delta>0\) means that the eligible catalogue contains a skill with lower population risk than the baseline.

## 3. Lemma: strongly-convex stochastic OGD

Write \(H_T=\sum_{t=1}^T1/t\).

**Lemma 3.1 — Per-skill stochastic OGD regret.** Under the assumptions in Section 2.2,
\[
\mathbb E\left[
\sum_{t=1}^{T}\bigl(F_k(w_{t,k})-F_k^\star\bigr)
\right]
\leq
\frac{G_k^2}{2\mu_k}H_T
\leq
\frac{G_k^2}{2\mu_k}(1+\log T).
\tag{3.1}
\]

**Proof.** Let \(w^\star=w_k^\star\), \(d_t=w_{t,k}-w^\star\), and \(\eta_t=1/(\mu_k t)\). Euclidean projection onto the closed convex set \(W_k\) is non-expansive relative to \(w^\star\), so
\[
\|d_{t+1}\|^2
\leq
\|d_t\|^2
-2\eta_t\langle g_{t,k},d_t\rangle
+\eta_t^2\|g_{t,k}\|^2.
\tag{3.2}
\]
Strong convexity gives
\[
F_k(w_{t,k})-F_k^\star
\leq
\left\langle
\mathbb E[g_{t,k}\mid\mathcal F_t],d_t
\right\rangle
-\frac{\mu_k}{2}\|d_t\|^2.
\tag{3.3}
\]
Taking conditional expectations in (3.2), rearranging, and using (3.3) gives
\[
\begin{aligned}
\mathbb E[F_k(w_{t,k})-F_k^\star]
&\leq
\frac{1}{2\eta_t}\mathbb E\|d_t\|^2
-\frac{1}{2\eta_t}\mathbb E\|d_{t+1}\|^2
-\frac{\mu_k}{2}\mathbb E\|d_t\|^2
+\frac{\eta_tG_k^2}{2}\\
&=
\frac{\mu_k(t-1)}{2}\mathbb E\|d_t\|^2
-\frac{\mu_kt}{2}\mathbb E\|d_{t+1}\|^2
+\frac{G_k^2}{2\mu_kt}.
\end{aligned}
\tag{3.4}
\]
Summing for \(t=1,\ldots,T\) telescopes the squared-distance terms to
\(-\frac{\mu_kT}{2}\mathbb E\|d_{T+1}\|^2\leq0\). The remaining sum is \(G_k^2H_T/(2\mu_k)\). Finally,
\[
H_T\leq1+\log T
\]
by integral comparison. This proves (3.1). \(\square\)

Because \(F_k\) and \(W_k\) are convex, the averaged parameter
\[
\bar w_{T,k}:=\frac1T\sum_{t=1}^T w_{t,k}\in W_k
\]
also satisfies, by Jensen's inequality,
\[
\mathbb E[F_k(\bar w_{T,k})]-F_k^\star
\leq \frac{G_k^2}{2\mu_kT}(1+\log T).
\tag{3.5}
\]
The average is an admissible policy only for the declared convex parameterization; parameter averaging is not automatically meaningful for an arbitrary neural-policy class.

## 4. Lemma: full-information selection regret

For \(K>1\), choose \(\eta=\sqrt{8\log K/T}\). The Hedge potential argument gives, for every realised loss array in \([0,1]\),
\[
\sum_{t=1}^T\sum_{k\in M}p_{t,k}\ell_{t,k}
-
\min_{k\in M}\sum_{t=1}^T\ell_{t,k}
\leq
\sqrt{\frac{T\log K}{2}}.
\tag{4.1}
\]
For \(K=1\), selector regret is zero. Define
\[
S_T(K):=
\begin{cases}
0,&K=1,\\
\sqrt{T\log K/2},&K>1.
\end{cases}
\]

The inequality is pathwise and remains valid when every active expert's policy parameter changes over time. It compares the mixture with each evolving active skill's realised loss sequence; Lemma 3.1 separately compares that sequence's expected loss with the best fixed parameter in its skill class.

## 5. Theorem: bounded-memory acquisition/refinement with protected retention

Let
\[
R_{\mathrm{learn}}(T,M):=
\max_{k\in M}\frac{G_k^2}{2\mu_k}(1+\log T),
\qquad
\rho_T(M):=\frac{S_T(K)+R_{\mathrm{learn}}(T,M)}{T}.
\]

**Theorem 5.1 — Bounded-memory continual improvement with protected-drift charge.** Suppose Sections 2.1–2.3 hold for a fixed target distribution during \(T\geq1\) rounds. Suppose a shared parameter is \(\theta_t\), each other protected skill \(i\in P\setminus\{j\}\) retains a fixed private parameter \(u_i\), and its risk \(F_i(\theta,u_i)\) is \(L_i\)-Lipschitz in \(\theta\). Let the shared-parameter path length satisfy, almost surely,
\[
V_T:=\sum_{t=1}^{T}\|\theta_t-\theta_{t-1}\|
\leq\bar V_T.
\]
Let \(q_i\geq0\) be fixed protection weights with
\(\sum_{i\in P\setminus\{j\}}q_i\leq1\). The index \(j\) is the skill being acquired or refined; the other protected skills form the retention comparator set.

Define net target improvement after charging protected-task degradation by
\[
\mathcal G_T:=
F_{\mathrm{base}}-\bar L_T
-\sum_{i\in P\setminus\{j\}}q_i
\bigl[F_i(\theta_T,u_i)-F_i(\theta_0,u_i)\bigr]_+.
\]
Then
\[
\boxed{
\mathbb E[\mathcal G_T]
\geq
\Delta-A_{\mathrm{mem}}(M)
-\frac{S_T(K)}{T}
-\frac{R_{\mathrm{learn}}(T,M)}{T}
-\bar V_T
\sum_{i\in P\setminus\{j\}}q_iL_i.
}
\tag{5.1}
\]
The active memory constraint also implies
\[
K\leq K_{\max}=
\left\lfloor\frac{B_{\mathrm{tot}}-B_{\mathrm{fix}}}{m_{\min}}\right\rfloor,
\]
provided the separate archive budget is feasible.

A positive right-hand side in (5.1) certifies positive expected net improvement on the declared target task after charging omitted-skill approximation, selector regret, parameter-learning regret, and protected behavioural drift.

**Proof.** Let \(L_{T,k}=\sum_{t=1}^T\ell_{t,k}\). Taking expectations in (4.1),
\[
\mathbb E[T\bar L_T]
\leq\mathbb E[\min_{k\in M}L_{T,k}]+S_T(K)
\leq\min_{k\in M}\mathbb E[L_{T,k}]+S_T(K).
\]
By the conditional loss-observation assumption and Lemma 3.1,
\[
\mathbb E[L_{T,k}]
=\sum_{t=1}^T\mathbb E[F_k(w_{t,k})]
\leq TF_k^\star+\frac{G_k^2}{2\mu_k}(1+\log T).
\]
Taking the minimum over active skills and bounding the additive term by its maximum over \(M\),
\[
\mathbb E[T\bar L_T]
\leq TF_M^\star+S_T(K)+R_{\mathrm{learn}}(T,M).
\]
Since \(F_M^\star=F_{\mathrm{all}}^\star+A_{\mathrm{mem}}(M)\),
\[
F_{\mathrm{base}}-\mathbb E[\bar L_T]
\geq
\Delta-A_{\mathrm{mem}}(M)
-\frac{S_T(K)+R_{\mathrm{learn}}(T,M)}{T}.
\tag{5.2}
\]
For each protected \(i\neq j\), Lipschitz continuity and the triangle inequality give
\[
\begin{aligned}
[F_i(\theta_T,u_i)-F_i(\theta_0,u_i)]_+
&\leq L_i\|\theta_T-\theta_0\|\\
&\leq L_i\sum_{t=1}^T\|\theta_t-\theta_{t-1}\|
\leq L_i\bar V_T.
\end{aligned}
\]
Multiplying by \(q_i\), summing, and subtracting this drift charge from (5.2) proves (5.1). The capacity bound follows from
\(B_{\mathrm{fix}}+Km_{\min}\leq B_{\mathrm{tot}}\). \(\square\)

### Acquisition versus refinement

- **Acquisition:** \(j\notin M\). A new eligible skill is learned in a free slot or after replacing an optional skill. \(F_{\mathrm{base}}\) is the current fallback risk. The candidate becomes active only if both active and archive budgets remain feasible.
- **Refinement:** \(j\in M\). \(F_{\mathrm{base}}\) is the current version's risk. The candidate is learned in a shadow state; the old active version is not silently overwritten. The new version is committed only after the independent Phase 05 validation gate accepts it and the version/lineage record fits the archive budget. Shadow memory is included in \(B_{\mathrm{fix}}\) or the per-skill cost.
- A conflicting record or changed target distribution changes the key defining \(D\), the loss, or the applicability domain. It therefore starts a separately versioned task epoch or causes abstention/revalidation; it is not silently averaged into the stationary objective assumed by this theorem.

## 6. Limits and non-claims

The theorem establishes an expected improvement lower bound for a specified stochastic-convex learner and a full-information selector. It does **not** establish:

1. Convexity or strong convexity of a general neural-policy objective.
2. Availability of unbiased stochastic subgradients or full-information loss vectors in an interactive environment.
3. Generalization outside the fixed target distribution and Phase 05 eligible skill catalogue.
4. A bound on \(A_{\mathrm{mem}}(M)\) from capacity alone. The omitted-skill lower bound shows this term can remain nonzero and can dominate the improvement certificate.
5. Preservation of a protected capability when shared parameters have unbounded or uncertified movement, or when a dependency is missing.
6. Dynamic regret for arbitrary task-distribution changes, switching-aware bandit regret, optimal memory allocation, or bit-level compression fidelity.
7. A deployed model, practical training recipe, or neural-network experiment.

If the shared parameter is frozen and protected policies use disjoint private blocks, then \(\bar V_T=0\) and the protected drift term is zero in this model. Otherwise the path-length/sensitivity charge is required. The path-length bound itself is an assumption, not a consequence of the OGD step size stated here.

## 7. Prior-art comparison and novelty status

Strongly-convex online gradient methods, Hedge, and path-length sensitivity are established tools. Continual-learning theory also includes cumulative generalization bounds and dynamic-regret analyses. The present theorem combines a restricted per-skill stochastic OGD learner, a full-information selector, a finite active registry, an explicit omitted-skill approximation gap, and a protected shared-parameter path-length charge. This is a description of scope, **not a novelty or priority claim**.

Relevant literature includes Friedman and Meir (2026), *PAC-Bayes Bounds for Cumulative Loss in Continual Learning*; Qiu et al. (2026), *Parameter-free Dynamic Regret: Time-varying Movement Costs, Delayed Feedback, and Memory*; and Zhao et al. (2024), *Adaptivity and Non-stationarity: Problem-dependent Dynamic Regret for Online Convex Optimization*. The result remains restricted and novelty-unestablished.

## 8. Verification boundary

- **Paper proof:** Lemma 3.1, the Hedge composition, Theorem 5.1, and the path-length retention inequality are proved under their stated assumptions.
- **Lean:** the added generic telescoping-potential declaration checks the algebraic reduction from a per-step potential inequality to a cumulative bound. It does not formalize Euclidean projection, stochastic conditional expectation, strong convexity, the stochastic OGD one-step inequality, Hedge's exponential-weights proof, or the complete theorem.
- **Python/SageMath:** exact-rational fixtures enumerate a finite quadratic stochastic-gradient example. They are sanity checks, not universal proofs.
- **CI:** verification status is pending until the updated branch's Phase 05–06 workflow executes successfully. A gated workflow is not a pass.
