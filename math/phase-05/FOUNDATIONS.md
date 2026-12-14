# Phase 05 — Mathematical Foundations for Skill Formation and Cross-Task Generalization

**Programme:** RAIA · **Phase:** 05 of 11 · **Research status:** conditional mathematical foundation with an isolated Lean verification target.

## 1. Purpose and boundary

Phase 03 distinguishes an interaction record from a procedural capability, and Phase 04 distinguishes observed association from a causally supported lesson. Phase 05 asks when validated experience can support a reusable policy and when that policy can be transferred to another task.

The central restriction is that a successful source-task episode is not, by itself, evidence that the same procedure will work under a different transition law, reward function, initial-state distribution, action interface, or task objective. Every transfer statement therefore names both a task-similarity condition and a source-performance certificate.

This phase is mathematical only. It does not train a policy, infer task similarity from live data, run an agent, or implement a skill registry. The formal results begin after a candidate policy and its evaluation evidence have been supplied.

## 2. Finite discounted task model

### Definition 2.1 — Finite discounted MDP

A finite discounted Markov decision process is

\[ M=(S,A,P,r,\gamma,\mu), \]

where S and A are nonempty finite state and action sets, P(·|s,a) is a probability distribution on S, r:S×A→[0,R] is a bounded reward function, γ∈[0,1) is a common discount factor, and μ is an initial-state distribution.

### Definition 2.2 — Stationary stochastic policy

A stationary policy is a Markov kernel π(·|s) on A. Its induced reward and transition kernel are

\[ r_M^\pi(s)=\sum_a \pi(a|s)r(s,a), \qquad P_M^\pi(s'|s)=\sum_a \pi(a|s)P(s'|s,a). \]

The discounted value is

\[ V_M^\pi(s)=\mathbb E_M^\pi\!\left[\sum_{t=0}^{\infty}\gamma^t r(s_t,a_t)\mid s_0=s\right], \quad J_M^\pi=\mathbb E_{s_0\sim\mu}[V_M^\pi(s_0)]. \]

Because rewards lie in [0,R], every such value lies in [0,R/(1−γ)]. This common range is used in the transition-law comparison below.

## 3. Task discrepancy and the fixed-policy simulation bound

### Definition 3.1 — Uniform reward discrepancy

For two MDPs M and N with common S, A, γ, and μ, define

\[ \varepsilon_r(M,N)=\sup_{s,a}|r_M(s,a)-r_N(s,a)|. \]

### Definition 3.2 — Uniform transition discrepancy

For probability distributions p,q on S use the event-supremum total-variation convention

\[ d_{TV}(p,q)=\sup_{B\subseteq S}|p(B)-q(B)|=\tfrac12\sum_{s'\in S}|p(s')-q(s')|. \]

Set

\[ \varepsilon_P(M,N)=\sup_{s,a}d_{TV}(P_M(\cdot|s,a),P_N(\cdot|s,a)). \]

### Lemma 3.3 — Bounded-expectation consequence of total variation

If p and q are probability distributions on the same finite set and f takes values in [0,H], then

\[ |\mathbb E_p f-\mathbb E_q f|\leq H d_{TV}(p,q). \]

**Proof.** For finite distributions, write d=p−q. Since the total mass of d is zero, its positive mass and the absolute value of its negative mass are both equal to one half of the L1 norm, which is dTV(p,q). The largest possible positive value of Σ d(s)f(s) is obtained by placing f=H on the positive part and f=0 on the negative part; it is at most H dTV(p,q). Reversing p and q gives the lower bound. The event-supremum and half-L1 forms agree on finite sets.

### Theorem 3.4 — Fixed-policy discounted simulation bound

Let M and N have common finite S and A, common γ∈[0,1), common initial law μ, rewards in [0,R], and

\[ \varepsilon_r(M,N)\leq\bar\varepsilon_r, \qquad \varepsilon_P(M,N)\leq\bar\varepsilon_P. \]

Then for every fixed stationary policy π,

\[ |J_M^\pi-J_N^\pi|\leq \delta, \qquad \delta:=\frac{\bar\varepsilon_r}{1-\gamma}+\frac{\gamma R\bar\varepsilon_P}{(1-\gamma)^2}. \]

**Proof.** Write the Bellman equations for V_M^π and V_N^π and let Δ=sup_s |V_M^π(s)−V_N^π(s)|. Add and subtract the expectation of V_N^π under P_M^π. The reward difference contributes at most εr. The expectation of V_M^π−V_N^π under a probability kernel contributes at most Δ. The change of transition law applied to V_N^π contributes at most (R/(1−γ)) εP by Lemma 3.3. Thus

\[ \Delta\leq\varepsilon_r+\gamma\Delta+\frac{\gamma R\varepsilon_P}{1-\gamma}. \]

Rearranging using 1−γ>0 gives the stated bound. Since μ is common, averaging the statewise value difference under μ does not enlarge the bound. □

**Scope.** The common initial law is essential to the displayed form. If the initial laws differ by at most εμ in total variation, an additional term R εμ/(1−γ) is required for each policy's value comparison. The theorem compares a fixed policy; it does not say that an optimal source policy remains optimal in the target task.

## 4. Skill records, applicability domains, and extraction

### Definition 4.1 — Skill

A skill k is a tuple

\[ k=(id_k,\pi_k,M_k^{ref},\Omega_k,\mathcal L_k,v_k), \]

where idk is a stable identifier, πk is a candidate procedure, Mref is its reference task, Ωk is its declared applicability domain, Lk is its source-evidence lineage, and vk is its validation state.

A candidate procedure may be stored as an option or history-dependent skill, but the transfer theorem in this phase applies only when it is represented by a stationary Markov policy kernel on the common state/action spaces. An applicability domain is a set of target tasks, not a claim that all tasks in that set are identical. A target belongs to Ωk only when the registered discrepancy bounds and evaluation conditions needed by the transfer certificate hold.

### Definition 4.2 — Experience-to-skill extraction

An extraction procedure is a partial map E from a finite, typed set of experience records to candidate skills. A successful output must contain the policy, reference-task description, applicability-domain conditions, evidence lineage, evaluation protocol, and validation status. Extraction is not validation: the fact that E returns a policy does not establish its causal attribution, source-task advantage, or transferability.

The causal-lesson evidence from Phase 04 may be used as a precondition in a later integrated theory, but Phase 05's Lean project deliberately does not import Phase 04 or any earlier Lean module. The present result takes the validated evidence record as an explicit input.

**Transfer applicability restriction.** The fixed-policy simulation theorem and its transfer corollaries compare the same stationary Markov policy kernel in the source and target MDPs. An option, temporally extended action, or policy with internal memory is not covered merely because it can be named as a skill. Such a procedure is covered only if its internal option state, termination state, and relevant history are incorporated into an augmented state space that makes the process Markov, and the common-state/action, reward-discrepancy, transition-discrepancy, initial-law, and policy-correspondence assumptions are then re-established on that augmented MDP. Otherwise a separate semi-MDP/option-level proof is required. The baseline policy must satisfy the same stationary Markov restriction.

## 5. Transfer certificates

### Definition 5.1 — Source-task advantage

Fix a stationary Markov baseline policy β on the same state/action spaces. The advantage of skill policy πk, itself required to be stationary Markov for this theorem, on task M is

\[ G_M(k,\beta)=J_M^{\pi_k}-J_M^\beta. \]

### Definition 5.2 — Source evaluation interval

A source evaluation produces an estimate Ĝ and a valid error radius η≥0 such that, on its declared coverage event,

\[ |G_{M^{ref}}(k,\beta)-\widehat G|\leq\eta. \]

η is a confidence radius for the advantage difference itself. It is not obtained by silently adding two independent confidence intervals; any sampling design and dependence assumptions must justify the stated coverage event.

### Proposition 5.3 — Advantage shift

If Theorem 3.4 applies to the same stationary Markov skill policy πk and stationary Markov baseline β with the same δ in both tasks, then

\[ |G_N(k,\beta)-G_M(k,\beta)|\leq 2\delta. \]

**Proof.** Expand the difference of the two advantages and apply the triangle inequality to the two fixed-policy return differences. □

### Theorem 5.4 — Conditional transfer interval

On the source evaluation coverage event, if the task-shift certificate is valid for both stationary Markov policies and the common state/action semantics are preserved, the target-task advantage obeys

\[ \widehat G-\eta-2\delta\leq G_N(k,\beta)\leq\widehat G+\eta+2\delta. \]

Consequently:

1. **Positive transfer is certified** when Ĝ−η−2δ>0.
2. **Negative transfer is certified** when Ĝ+η+2δ<0; the skill must not be transferred under this comparison.
3. **Abstention is required** when the interval contains zero. The evidence does not establish improvement or degradation.

**Proof.** The source interval places G_M between Ĝ−η and Ĝ+η. Proposition 5.3 expands each endpoint by 2δ in the adverse direction. The three decisions follow from the sign of the resulting interval. □

The theorem is conditional on the source evaluation's coverage event and the deterministic task-shift certificate. It does not turn an empirical similarity score into a certified upper bound. Estimating εr and εP, validating a causal graph, or checking a target distribution remain separate obligations.

## 6. Skill composition

### Definition 6.1 — Guard-partitioned composition

Let K be a finite skill index set and let {Ωk}k∈K be a partition of a declared state domain: the guards cover the domain and are pairwise disjoint there. A router ρ selects the unique skill whose guard contains the current state. The composed policy is

\[ \pi_{comp}(\cdot|s)=\pi_{\rho(s)}(\cdot|s). \]

### Proposition 6.2 — Well-defined guarded composition

Under guard coverage and uniqueness, every state in the declared domain is assigned exactly one skill, and the composed policy equals that selected skill's policy on that state.

This proposition is a policy-routing specification only. It does not prove that arbitrary options with different termination rules can be composed without changing their semantics. For a trajectory-level guarantee, each selected region must also be closed under the relevant transition law, or the handoff and termination behavior must be modeled explicitly. Nor does componentwise positive transfer imply a global improvement when a router changes the distribution of visited states.

## 7. Contradictory experience and skill revision

Represent a scalar performance or causal-effect claim by an evidence interval I=[l,u]. Two intervals with u1<l2 (or u2<l1) have empty intersection. If both refer to the same task version, estimand, evaluation protocol, and assumptions, they cannot both contain the same true scalar value. The skill record must therefore become conflicted, stale, or versioned for revalidation; it must not silently average incompatible evidence.

Overlapping intervals are not proof that evidence is compatible: the estimands, target distributions, or assumptions may still differ. A new episode changes a skill only through an explicit update rule that preserves the prior record and its lineage.

## 8. Assumptions, counterexamples, and non-claims

The transfer theorem needs common state/action semantics, a shared discount factor, bounded rewards, a common initial law, uniform reward/transition discrepancy bounds, a fixed policy and baseline, and a valid source evaluation interval. If action meanings differ, state spaces are not aligned, the target uses a different reward objective, or the task-shift bounds are unknown, the theorem cannot be applied without a mapping or a new proof.

Counterexamples are immediate when these assumptions are removed: an action label can reverse meaning; an arbitrarily large reward shift can reverse any finite source advantage; a transition shift can move all mass to states where the source policy performs poorly; or a source estimate without valid coverage can have the wrong sign.

No general claim is made that every skill can transfer, that all transfer is beneficial, that a skill can be extracted from arbitrary episodes, or that an arbitrary hierarchy of policies improves global return. No novelty claim is made.


## 9. Finite-dictionary extraction and per-decision evaluation

The extension document EXTENDED-RESULTS.md defines a fixed, nonempty policy dictionary \(\Pi_0\), selects the empirical best policy on an extraction sample, and evaluates it on an independent held-out sample. The per-decision likelihood ratio for the prefix through time \(t\) yields
\[
Z_{\mathrm{PD}}^\pi=\sum_{t=0}^{H-1}\gamma^t
\left(\prod_{u=0}^t\frac{\pi_u(A_u\mid h_u)}{b_u(A_u\mid h_u)}\right)R_t.
\]
With a common initial-history law, common environment kernels, IID episodes, bounded rewards, finite horizon, known behaviour propensities bounded below on target support, this estimator is unbiased and bounded by
\[
B_{\mathrm{PD}}=R\sum_{t=0}^{H-1}\gamma^t\beta^{-(t+1)}.
\]
Hoeffding and a finite union bound give uniform finite-class coverage. Extraction and validation are separated; positive validation is accepted only when the lower confidence endpoint for gain over baseline is positive. The result is within-dictionary and does not imply discovery of an optimal policy outside the declared class.

A composite policy must be evaluated as a complete candidate. Component-wise gains are not additive guarantees when routing changes the state-visitation distribution.

## 10. Primitive-to-option coupling for bounded-duration options

The extension derives rather than assumes a semi-MDP option discrepancy. If two primitive tasks have uniform one-step transition TV discrepancy \(\varepsilon_P\), common reward/transition semantics, and the same option policy, initiation rule, termination rule, and internal randomization whenever observed histories agree, then maximal coupling over at most \(L\) transitions gives
\[
d_{\mathrm{TV}}(Q_M^\omega,Q_N^\omega)\leq\min(1,L\varepsilon_P).
\]
If one-step expected rewards differ by at most \(\varepsilon_r\), the within-option discounted reward discrepancy is bounded by
\[
\varepsilon_R^\omega=
\sum_{u=0}^{L-1}\gamma^u
[\varepsilon_r+R\min(1,u\varepsilon_P)].
\]
The fixed-meta-policy semi-MDP value gap is at most
\[
\frac{\varepsilon_R^\omega}{1-\gamma}
+\frac{\gamma R\min(1,L\varepsilon_P)}{(1-\gamma)^2}.
\]
A different initial decision-state law with TV distance \(\varepsilon_\mu\) adds \(R\varepsilon_\mu/(1-\gamma)\).

The theorem does not cover task-specific hidden controller inputs, different termination semantics, non-uniform errors on reachable state/action pairs, or unbounded durations without a tail/coupling condition. The coupling derivation uses standard maximal coupling and a union bound; no novelty claim is made.


## 11. Per-decision doubly robust OPE and diagnostics

A second held-out evaluator augments per-decision importance sampling with a fitted target-policy action-value model. Define \(\widehat V_t(h)=\sum_a\pi_t(a\mid h)\widehat Q_t(h,a)\), \(\widehat V_H=0\), and
\[
Z_{\rm DR}^\pi=\widehat V_0(H_0)+
\sum_{t=0}^{H-1}\gamma^t\widehat W_{0:t}^\pi
[R_t+\gamma\widehat V_{t+1}(H_{t+1})-\widehat Q_t(H_t,A_t)].
\]
Nuisance models are fitted independently of validation episodes. Under the shared initial-history/environment-kernel assumptions and target-support overlap, the score is unbiased if either the fitted behaviour propensity is correct on target support or the fitted action-value model is the correct target-policy Bellman Q-function. When both are misspecified, the theorem does not assert zero bias.

With bounded fitted Q/V and \(\widehat b\geq\beta\), the score range is at most \(B_H+2D_{\rm DR}\), where \(D_{\rm DR}=\sum_t\gamma^t\beta^{-(t+1)}B_{H-t}\). Hoeffding and a finite-class union bound give a uniform interval for IID held-out episodes. The Lean module now checks the residual telescoping identity algebraically; it does not formalize the likelihood-ratio change of measure, correctness of a nuisance model, or concentration.

Effective sample size \((\sum W_i)^2/\sum W_i^2\) is reported as a diagnostic only. Clipping a nonnegative prefix weight at \(c_t\) creates a nonnegative bias bounded by \(R\sum_t\gamma^t\mathbb E[(W_{0:t}-c_t)_+]\); a clipped confidence interval must add a separately justified upper bound on this tail. ESS does not fix support failure or replace a confidence argument.

Demonstrations can narrow a candidate policy dictionary. They do not generally identify a unique reward function, so RAIA validates executable policies rather than assuming a unique latent reward. A demonstration-derived dictionary must be frozen independently of the validation set.
