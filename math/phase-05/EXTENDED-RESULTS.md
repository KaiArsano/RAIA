# Phase 05 — Extended Results: Trajectory Validation, Policy Extraction, and Semi-MDP Transfer

**Scope:** This extension adds finite-horizon trajectory evaluation, independent holdout validation, and a direct semi-MDP comparison theorem. The existing stationary-MDP result remains intact. The guarantees do not cover unsupported actions, arbitrary history-dependent policies without a finite representation, or arbitrary dependent logs without a valid sampling argument.

## 1. Typed skill and option object

A skill is recorded as
\[
\mathsf{Skill}_k=(\omega_k,\Omega_k,\mathcal L_k,\mathcal E_k,\mathcal V_k),
\]
where \(\omega_k\) is a policy or temporal procedure, \(\Omega_k\) its applicability domain, \(\mathcal L_k\) its provenance, \(\mathcal E_k\) the evidence, and \(\mathcal V_k\) its validation state. Every certificate is keyed by the task distribution, evaluation population, reward scale, horizon, baseline, and policy version.

An option is the standard triple
\[
\omega=(I_\omega,\pi_\omega,\beta_\omega),
\]
with initiation set, intra-option policy, and termination rule. The semi-MDP result below assumes termination almost surely in finite positive time.

## 2. Trajectory off-policy evaluation and policy extraction

Fix a finite horizon \(H\), discount \(\gamma\in[0,1]\), and rewards \(0\leq R_t\leq R\). Let \(h_t\) denote the logged history before action \(t\). A known behaviour policy \(b_t(a\mid h_t)\) logs action propensities. For all actions that a target policy \(\pi\) may select, assume
\[
b_t(a\mid h_t)\geq\beta>0.
\]
This is the overlap condition. A target action outside logging support is not evaluable by this ratio.

Within one task, assume target-policy evaluation uses the same initial-history distribution as behaviour logging and the same environment transition/reward kernels; only the conditional action-selection rule differs. Validation episodes are IID draws from the declared behaviour process.

For one logged episode define
\[
W^\pi=\prod_{t=0}^{H-1}
\frac{\pi_t(A_t\mid h_t)}{b_t(A_t\mid h_t)},\quad
G_H=\sum_{t=0}^{H-1}\gamma^tR_t,\quad
Z^\pi=W^\pi G_H.
\]
Let \(B_H=R(1-\gamma^H)/(1-\gamma)\) for \(\gamma<1\), and \(B_H=HR\) for \(\gamma=1\). Then \(0\leq G_H\leq B_H\), \(W^\pi\leq\beta^{-H}\), and
\[
0\leq Z^\pi\leq B_H\beta^{-H}.
\]

### Lemma 2.1 — Importance-sampling identity

For a fixed target policy with support contained in the behaviour support,
\[
\mathbb E_b[Z^\pi]=J_H^\pi,
\]
where \(J_H^\pi\) is the expected \(H\)-step discounted return under \(\pi\).

**Proof.** For each trajectory, the likelihood ratio of the target action-selection law relative to the behaviour action-selection law is the product \(W^\pi\). The environment's conditional transition and reward laws are unchanged when the same history and action are fixed. Thus multiplying each behaviour trajectory probability by \(W^\pi\) gives its target-policy probability. Summing weighted returns over trajectories gives the target expectation. Support containment guarantees that the required ratios are defined. \(\square\)

Let \(D_{\rm ext}\) be an extraction dataset and \(D_{\rm val}\) an independent validation dataset of \(n\) IID episodes. An extraction map outputs a nonempty finite candidate set \(\widehat\Pi=\mathcal E(D_{\rm ext})\) with \(1\leq|\widehat\Pi|\leq K\). The validation sample must not be used to enlarge that set. Conditional on \(D_{\rm ext}\), the candidate set is fixed.

For \(\pi\in\widehat\Pi\), define
\[
\widehat J_H^\pi=\frac1n\sum_{i=1}^n Z_i^\pi,\qquad
r_{\rm OPE}=B_H\beta^{-H}
\sqrt{\frac{\log(2K/\alpha)}{2n}}.
\]

### Theorem 2.2 — Uniform finite-class trajectory evaluation

Conditional on the extraction dataset, with probability at least \(1-\alpha\),
\[
\forall\pi\in\widehat\Pi:\quad
|\widehat J_H^\pi-J_H^\pi|\leq r_{\rm OPE}.
\]

**Proof.** Lemma 2.1 gives unbiasedness. The \(n\) independent episode-level summands lie in an interval of width \(B_H\beta^{-H}\). Hoeffding's inequality gives a two-sided failure probability at most
\(2\exp(-2nr_{\rm OPE}^2/(B_H^2\beta^{-2H}))=\alpha/K\)
for one policy. A union bound over at most \(K\) policies gives failure probability at most \(\alpha\). Conditioning on the independent extraction dataset keeps the evaluated class fixed. \(\square\)

### Corollary 2.3 — Within-class extraction guarantee

If \(\widehat\pi\) maximizes \(\widehat J_H^\pi\) over \(\widehat\Pi\), then on the event of Theorem 2.2,
\[
J_H^{\widehat\pi}\geq
\max_{\pi\in\widehat\Pi}J_H^\pi-2r_{\rm OPE}.
\]

**Proof.** Let \(\pi^\star\) maximize the true return over the finite class. Uniform coverage and empirical optimality give
\[
J_H^{\widehat\pi}\geq\widehat J_H^{\widehat\pi}-r_{\rm OPE}
\geq\widehat J_H^{\pi^\star}-r_{\rm OPE}
\geq J_H^{\pi^\star}-2r_{\rm OPE}.
\]
\(\square\)

This guarantee compares candidates only within \(\widehat\Pi\). It does not show that the class contains an optimal skill or that a successful trajectory identifies a unique reusable policy. Selecting candidates and evaluating them on the same unrestricted data invalidates this fixed-class union-bound argument.

## 3. Trajectory task comparison and negative-transfer decision

Let tasks \(\mathsf M,\mathsf N\) have aligned finite-horizon histories and action semantics. Each has an independent held-out sample of \(n_q\) episodes, logged by a behaviour policy with target-support propensity at least \(\beta_q>0\), for \(q\in\{\mathsf M,\mathsf N\}\). Let the same candidate class \(\Pi\), with \(|\Pi|\leq K\), be selected independently of both validation samples. Set
\[
r_q=B_H\beta_q^{-H}
\sqrt{\frac{\log(4K/\alpha)}{2n_q}},\qquad
\widehat\delta_\Pi=
\max_{\pi\in\Pi}|\widehat J_{H,\mathsf M}^\pi-
\widehat J_{H,\mathsf N}^\pi|+r_{\mathsf M}+r_{\mathsf N}.
\]

### Theorem 3.1 — Policy-class trajectory discrepancy certificate

With probability at least \(1-\alpha\),
\[
\sup_{\pi\in\Pi}
|J_{H,\mathsf M}^\pi-J_{H,\mathsf N}^\pi|
\leq\widehat\delta_\Pi.
\]

**Proof.** Apply Theorem 2.2 separately to the two validation streams with error allocation \(\alpha/2\). A union bound over the two streams and all \(K\) policies gives simultaneous coverage with probability at least \(1-\alpha\). For every \(\pi\), the triangle inequality then gives
\[
|J_{\mathsf M}^\pi-J_{\mathsf N}^\pi|
\leq|\widehat J_{\mathsf M}^\pi-\widehat J_{\mathsf N}^\pi|
+r_{\mathsf M}+r_{\mathsf N}
\leq\widehat\delta_\Pi.
\]
Taking the supremum proves the claim. \(\square\)

For a candidate \(\pi\in\Pi\) and baseline \(b\in\Pi\), define source advantage
\(g_{\mathsf M}=J_{\mathsf M}^\pi-J_{\mathsf M}^b\), with estimate
\(\widehat g_{\mathsf M}=\widehat J_{\mathsf M}^\pi-\widehat J_{\mathsf M}^b\).

### Corollary 3.2 — Target-task advantage interval

On the event of Theorem 3.1,
\[
g_{\mathsf N}\in
[\widehat g_{\mathsf M}-2r_{\mathsf M}-2\widehat\delta_\Pi,\,
 \widehat g_{\mathsf M}+2r_{\mathsf M}+2\widehat\delta_\Pi].
\]

**Proof.** Source evaluation errors for candidate and baseline imply
\(|g_{\mathsf M}-\widehat g_{\mathsf M}|\leq2r_{\mathsf M}\).
Theorem 3.1 implies
\[
|g_{\mathsf N}-g_{\mathsf M}|
\leq|J_{\mathsf N}^\pi-J_{\mathsf M}^\pi|
+|J_{\mathsf N}^b-J_{\mathsf M}^b|
\leq2\widehat\delta_\Pi.
\]
The triangle inequality proves the interval. \(\square\)

Accept transfer only when the lower endpoint is positive; reject positive transfer only when the upper endpoint is negative; otherwise abstain. This is a policy-class return discrepancy, not a transition-kernel distance and not a certificate for policies outside \(\Pi\).

## 4. Semi-MDP option transfer

An option starts at decision state \(s\), follows its intra-option policy until termination, accumulates discounted reward, and terminates after a positive integer duration \(d\) in state \(s'\). The option-level transition-duration kernel is
\[
Q_q(s',d\mid s,o)=
\Pr_q\{S_\tau=s',\tau=d\mid S_0=s,o\},
\]
and expected within-option discounted reward is
\[
\bar r_q(s,o)=
\mathbb E_q\!\left[
\sum_{u=0}^{\tau-1}\gamma^uR_u
\ \middle|\ S_0=s,o\right].
\]
Assume termination is almost sure in finite time, primitive rewards lie in \([0,R]\), and \(\gamma<1\). Then \(0\leq\bar r_q(s,o)\leq R/(1-\gamma)\). Use the same option initiation sets, intra-option policies, and termination rules in both tasks.

A stationary meta-policy \(\mu(o\mid s)\) selects only options whose initiation sets contain \(s\). Its semi-MDP Bellman operator is
\[
(T_q^\mu V)(s)=\sum_o\mu(o\mid s)\left[
\bar r_q(s,o)+\sum_{s',d}Q_q(s',d\mid s,o)\gamma^dV(s')\right].
\]
Since \(d\geq1\), the operator is a contraction in sup norm with modulus at most \(\gamma\).

Assume both semi-MDPs have the same state/option spaces, discount, initial decision-state law, and admissible \(\mu\), and
\[
\sup_{s,o}|\bar r_{\mathsf M}(s,o)-\bar r_{\mathsf N}(s,o)|
\leq\varepsilon_R,
\]
\[
\sup_{s,o}d_{\rm TV}\bigl(
Q_{\mathsf M}(\cdot,\cdot\mid s,o),
Q_{\mathsf N}(\cdot,\cdot\mid s,o)\bigr)\leq\varepsilon_Q,
\]
where TV is event-supremum TV on the joint terminal-state/duration space.

### Theorem 4.1 — Semi-MDP fixed-meta-policy simulation bound

For every admissible stationary meta-policy \(\mu\),
\[
|J_{\mathsf M}^{\mu}-J_{\mathsf N}^{\mu}|
\leq\frac{\varepsilon_R}{1-\gamma}
+\frac{R\varepsilon_Q}{(1-\gamma)^2}.
\]

**Proof.** Let \(V_q^\mu\) be the Bellman fixed point and
\(D=\|V_{\mathsf M}^\mu-V_{\mathsf N}^\mu\|_\infty\).
Subtract the two Bellman equations and add/subtract
\(T_{\mathsf M}^\mu V_{\mathsf N}^\mu\).
The reward term contributes at most \(\varepsilon_R\).
The contraction term contributes at most \(\gamma D\).
For the kernel discrepancy, the function
\((s',d)\mapsto\gamma^dV_{\mathsf N}^\mu(s')\) lies in
\([0,R/(1-\gamma)]\); the TV expectation inequality contributes at most
\(R\varepsilon_Q/(1-\gamma)\). Therefore
\[
D\leq\varepsilon_R+\gamma D+\frac{R\varepsilon_Q}{1-\gamma}.
\]
Rearranging gives the displayed bound. A common initial law averages the statewise values without increasing their sup-norm difference. \(\square\)

This theorem assumes a direct discrepancy bound on the joint duration/terminal-state kernel. It does not derive that bound from primitive-step MDP discrepancies. Long options may amplify primitive discrepancies. Non-terminating options or hidden history require a different model or an augmented decision state.

## 5. Contradictory experiences and versioned evidence

Each evidence item has a comparison key containing task distribution, evaluation population, horizon, reward scale, policy/option version, baseline, and estimand. Evidence with different keys is non-comparable and is not averaged.

For two confidence intervals \(C_1,C_2\) for the same scalar target with respective coverage levels \(1-\alpha_1\) and \(1-\alpha_2\), the intersection \(C_1\cap C_2\), when nonempty, covers on the joint-coverage event; the union bound gives joint coverage at least \(1-\alpha_1-\alpha_2\), without an independence assumption. If the intervals are disjoint, they cannot both contain the same target, so at least one coverage event failed. The probability of observing such a conflict is at most \(\alpha_1+\alpha_2\). Mark the skill contested, freeze automatic overwrite, retain both versions and provenance, and request fresh evaluation. Overlap does not authorize multiplying likelihoods or treating duplicated records as independent evidence.

## 6. Boundaries and references

The full importance ratio can be as large as \(\beta^{-H}\), so the finite-horizon Hoeffding radius may be conservative. Martingale-based anytime-valid OPE is available under different assumptions and requires its own estimator and filtration proof. Per-decision and doubly robust estimators are not silently imported here.

References:
- Precup, D., Sutton, R. S., and Singh, S. (2000). “Eligibility Traces for Off-Policy Policy Evaluation.” *Proceedings of ICML*.
- Waudby-Smith, I., Wu, L., Ramdas, A., Karampatziakis, N., and Mineiro, P. (2024). “Anytime-valid off-policy inference for contextual bandits.” [DOI 10.1145/3643693](https://doi.org/10.1145/3643693).
- Sutton, R. S., Precup, D., and Singh, S. (1999). “Between MDPs and semi-MDPs: A framework for temporal abstraction in reinforcement learning.” *Artificial Intelligence* 112(1–2), 181–211. [DOI 10.1016/S0004-3702(99)00052-1](https://doi.org/10.1016/S0004-3702(99)00052-1).


---

# 7. A concrete finite-dictionary skill extraction and certification rule

The preceding OPE theorem treats the candidate class as an input to extraction. This section fixes a complete measurable extraction rule and states exactly what it can guarantee. It does not claim to invent a policy outside the dictionary.

## 7.1 Skill dictionary and record

Fix a finite nonempty dictionary
\[
\Pi_0=\{\pi_1,\ldots,\pi_K\},\qquad K\geq1,
\]
and a baseline policy \(\pi_0\). Each dictionary element may be a stationary policy or a temporally extended controller represented as a history-dependent primitive-action policy with its termination rule included in the history. The task semantics and policy versions are fixed throughout extraction and validation.

A skill record is
\[
\mathsf{Skill}_k=(\pi_k,\Omega_k,\mathcal L_k,\mathcal E_k,
\mathcal V_k,v_k,c_k),
\]
where \(\Omega_k\) is the applicability domain, \(\mathcal L_k\) its provenance, \(\mathcal E_k\) its evaluation evidence, \(\mathcal V_k\) its validation state, \(v_k\) its version, and \(c_k\) its active storage cost.

## 7.2 Per-decision importance sampling

For episode \(i\), define the cumulative prefix weight
\[
W_{i,0:t}^{\pi}
=\prod_{u=0}^{t}
\frac{\pi_u(A_{i,u}\mid h_{i,u})}
     {b_u(A_{i,u}\mid h_{i,u})},
\]
and the per-decision score
\[
Z_{i,\mathrm{PD}}^\pi
=\sum_{t=0}^{H-1}\gamma^t
W_{i,0:t}^{\pi}R_{i,t}.
\]
Assume rewards lie in \([0,R]\), episodes are IID from the same behaviour process, the target and behaviour policies share the same initial-history law and environment transition/reward kernels, and the known behaviour propensities satisfy
\[
b_t(a\mid h)\geq\beta>0
\]
for every action supported by any candidate target policy. Then each prefix weight is at most \(\beta^{-(t+1)}\), and
\[
0\leq Z_{i,\mathrm{PD}}^\pi\leq
B_{\mathrm{PD}}
:=R\sum_{t=0}^{H-1}\gamma^t\beta^{-(t+1)}.
\]

### Lemma 7.1 — Per-decision importance-sampling identity

For every fixed target policy \(\pi\) satisfying the support condition,
\[
\mathbb E_b[Z_{i,\mathrm{PD}}^\pi]=J_H^\pi.
\]

**Proof.** At each time \(t\), the product \(W_{i,0:t}^\pi\) is the Radon–Nikodym likelihood ratio for the target action-selection law on the trajectory prefix ending with action \(t\), relative to the behaviour action-selection law. The conditional environment transition and reward kernels are common between the two policies. Therefore, for each \(t\),
\[
\mathbb E_b[W_{i,0:t}^\pi R_{i,t}]
=\mathbb E_\pi[R_{i,t}].
\]
Multiply by \(\gamma^t\), sum over the finite horizon, and use linearity of expectation. \(\square\)

The deterministic range bound satisfies
\[
B_{\mathrm{PD}}\leq
R\beta^{-H}\sum_{t=0}^{H-1}\gamma^t
=B_H\beta^{-H},
\]
so the per-decision construction has no larger worst-case range bound than the full-trajectory product estimator under these same assumptions. It is still potentially conservative and still depends exponentially on horizon through the final prefix.

### Theorem 7.2 — Uniform finite-class per-decision OPE

For \(n\) IID held-out episodes and a fixed finite nonempty policy class
\(\Pi^+\) of size \(K^+\), let
\[
\widehat J_{\mathrm{PD}}^\pi
=\frac1n\sum_{i=1}^nZ_{i,\mathrm{PD}}^\pi,\qquad
r_{\mathrm{PD}}
=B_{\mathrm{PD}}
\sqrt{\frac{\log(2K^+/\alpha)}{2n}}.
\]
Then, with probability at least \(1-\alpha\),
\[
\forall\pi\in\Pi^+:\quad
|\widehat J_{\mathrm{PD}}^\pi-J_H^\pi|
\leq r_{\mathrm{PD}}.
\]

**Proof.** Lemma 7.1 gives unbiasedness. The episode scores are IID and lie in an interval of width \(B_{\mathrm{PD}}\). Hoeffding gives a two-sided error probability at most \(\alpha/K^+\) for one policy at the stated radius. A union bound over the finite policy class proves the result. \(\square\)

If importance weights are clipped at a cap \(c\), unbiasedness is generally lost. A valid interval must add a justified upper bound on clipping bias, such as a bound on
\(\mathbb E_b[(W-c)_+G_H]\); clipping without a bias term is not covered by Theorem 7.2.

## 7.3 Concrete extraction and independent certification

Let \(D_{\rm ext}\) contain \(n_{\rm ext}\) IID source-task episodes and \(D_{\rm val}\) contain \(n_{\rm val}\) independent IID validation episodes from the same behaviour process. The two datasets are disjoint. Use the per-decision estimator and the same nonempty dictionary \(\Pi_0\).

Define
\[
\widehat k
=\operatorname*{arg\,max}_{1\leq k\leq K}
\widehat J_{\mathrm{PD},D_{\rm ext}}^{\pi_k},
\]
with a fixed deterministic tie-break. This is a fully specified finite-dictionary extraction rule. Let \(r_{\rm ext}\) be the Theorem 7.2 radius with \(K^+=K\), sample size \(n_{\rm ext}\), and error \(\alpha_{\rm ext}\). Then, with probability at least \(1-\alpha_{\rm ext}\),
\[
J_H^{\widehat k}
\geq\max_{k\leq K}J_H^{\pi_k}-2r_{\rm ext}.
\]
This is a within-dictionary approximation guarantee, not a guarantee that the dictionary contains an optimal policy.

For independent validation, take \(\Pi^+=\Pi_0\cup\{\pi_0\}\), of size at most \(K+1\), and use level \(\alpha_{\rm val}\). If
\[
\widehat g_{\rm val}
=\widehat J_{\mathrm{PD},D_{\rm val}}^{\pi_{\widehat k}}
-\widehat J_{\mathrm{PD},D_{\rm val}}^{\pi_0},
\]
then the uniform validation event implies
\[
|\,\widehat g_{\rm val}
-(J_H^{\pi_{\widehat k}}-J_H^{\pi_0})\,|
\leq2r_{\rm val}.
\]
Accept the skill as a positive capability on the source task only when
\[
\widehat g_{\rm val}-2r_{\rm val}>0.
\]
On the joint extraction/validation event, this procedure never positively accepts a skill whose true source-task advantage is nonpositive. The joint failure probability is at most
\(\alpha_{\rm ext}+\alpha_{\rm val}\). The candidate class is fixed before validation; conditional on extraction data, \(\widehat k\) is fixed, and the uniform validation event covers it.

This is an explicit mathematical model of extracting a reusable skill from ordinary trajectories: candidate procedures are represented by a finite dictionary, selected on one set of episodes, and independently validated on another. It is not a theorem that arbitrary successful subsequences uniquely identify a policy. If the dictionary is learned from the validation data, a fresh holdout or an adaptive OPE confidence sequence is required.

## 7.4 Certified applicability domain

For a finite declared collection of target tasks \(\mathcal Q\), attach to the skill only those target task identifiers for which a simultaneous transfer interval has a strictly positive lower endpoint. In particular, for source task \(\mathsf M\), target task \(\mathsf N\), candidate \(\pi_{\widehat k}\), and baseline \(\pi_0\), define
\[
\widehat\delta_\Pi
=\max_{\pi\in\Pi^+}
|\widehat J_{\mathsf M}^\pi-\widehat J_{\mathsf N}^\pi|
+r_{\mathsf M}+r_{\mathsf N},
\]
where each task-specific radius uses its own behaviour overlap and held-out episode count, and \(\Pi^+=\Pi_0\cup\{\pi_0\}\). Let
\(\widehat g_{\mathsf M}
=\widehat J_{\mathsf M}^{\pi_{\widehat k}}
-\widehat J_{\mathsf M}^{\pi_0}\). The target advantage interval is
\[
\left[
\widehat g_{\mathsf M}-2r_{\mathsf M}-2\widehat\delta_\Pi,\;
\widehat g_{\mathsf M}+2r_{\mathsf M}+2\widehat\delta_\Pi
\right].
\]
For simultaneous task coverage, allocate the validation error over the finite task list before examining its outcomes. Define
\[
\Omega_{\widehat k}^{\rm cert}
=\left\{\mathsf N\in\mathcal Q:
\widehat g_{\mathsf M}-2r_{\mathsf M}
-2\widehat\delta_{\Pi,\mathsf M,\mathsf N}>0\right\}.
\]
Only these task identifiers are certified applicability members. A task outside this set is not necessarily incompatible; it is simply not positively certified by the available evidence.

## 7.5 Composition and its validation boundary

A finite guard partition yields a well-defined stationary composite policy, as established earlier. To obtain a performance guarantee for the composite, include the composite controller itself in the finite evaluation class and validate its global return against the declared baseline. Component-wise positive results alone do not imply a positive global composed return: routing can change state visitation and therefore the frequency with which each component is used.

An option controller may be included in the same finite dictionary when it is represented as a history-dependent primitive policy with the option state and termination state included in the logged history. The option-kernel theorem below supplies a second route when a semi-MDP representation is available.

# 8. Deriving option-level discrepancy from primitive-step MDP discrepancy

The earlier semi-MDP comparison assumed a direct discrepancy bound on the joint terminal-state/duration kernel. Under a bounded option duration and common option semantics, that premise can be derived from a primitive-step transition bound.

## 8.1 Primitive task and shared option assumptions

Let \(\mathsf M,\mathsf N\) have common finite state and action spaces, common discount \(\gamma\in[0,1)\), common initial decision-state law, expected one-step rewards \(r_q(s,a)\in[0,R]\), and transition kernels \(P_q(\cdot\mid s,a)\), \(q\in\{\mathsf M,\mathsf N\}\). Assume
\[
\sup_{s,a}|r_{\mathsf M}(s,a)-r_{\mathsf N}(s,a)|
\leq\varepsilon_r,
\qquad
\sup_{s,a}d_{\rm TV}
(P_{\mathsf M}(\cdot\mid s,a),P_{\mathsf N}(\cdot\mid s,a))
\leq\varepsilon_P.
\]

An option \(\omega=(I_\omega,\pi_\omega,\beta_\omega)\) has identical initiation semantics, intra-option action rule, and termination rule in both tasks. These rules are measurable functions of a common observed state/action/option history and use the same conditional randomization law. The option duration \(\tau_\omega\) satisfies
\[
1\leq\tau_\omega\leq L
\quad\text{almost surely}
\]
in either task, for one fixed positive integer \(L\). No task-specific hidden input is available to the option controller.

Let \(Q_q^\omega(s',d\mid s)\) be the joint law of terminal state and duration when the option starts at \(s\), and let
\[
\bar r_q^\omega(s)
=\mathbb E_q\!\left[
\sum_{u=0}^{\tau_\omega-1}\gamma^u r_q(S_u,A_u)
\;\middle|\;S_0=s,\omega\right].
\]

## 8.2 Lemma — coupling bound for the option termination kernel

For every start state and option,
\[
d_{\rm TV}\!\left(
Q_{\mathsf M}^\omega(\cdot,\cdot\mid s),
Q_{\mathsf N}^\omega(\cdot,\cdot\mid s)
\right)
\leq\varepsilon_Q
:=\min\{1,L\varepsilon_P\}.
\]

**Proof.** Start both option executions at the same state and couple their internal randomization so that, whenever their observed histories agree, they select the same action and make the same termination decision. Given a common state/action, a maximal coupling of the two primitive transition kernels makes the next states equal with probability at least \(1-\varepsilon_P\), by the definition of total variation. At each of at most \(L\) primitive transitions, conditional on no previous divergence, the probability of a new divergence is at most \(\varepsilon_P\). The union bound therefore gives probability at most \(L\varepsilon_P\) that the coupled histories ever diverge before option termination. If no divergence occurs, both options terminate at the same duration and in the same terminal state. The coupling characterization of total variation bounds the TV distance between their terminal-state/duration laws by the probability that the coupled outputs differ. TV is also at most one, proving the minimum bound. \(\square\)

## 8.3 Lemma — within-option reward discrepancy

For every start state and option,
\[
|\bar r_{\mathsf M}^\omega(s)-\bar r_{\mathsf N}^\omega(s)|
\leq\varepsilon_R^\omega
:=\sum_{u=0}^{L-1}\gamma^u
\left(\varepsilon_r+R\min\{1,u\varepsilon_P\}\right).
\]

**Proof.** Use the same coupling as in Lemma 8.2. Before primitive step \(u\), the probability that the coupled histories have diverged is at most \(\min\{1,u\varepsilon_P\}\). If the histories still agree, the states and coupled actions agree, the option termination decisions agree, and the expected immediate reward discrepancy is at most \(\varepsilon_r\). If histories have diverged, the two expected reward contributions (with a zero contribution after termination) both lie in \([0,R]\), so their absolute difference is at most \(R\). Thus the expected absolute difference between the two step-\(u\) reward contributions is at most
\(\varepsilon_r+R\min\{1,u\varepsilon_P\}\). Multiply by \(\gamma^u\), sum over the at most \(L\) steps, and apply the triangle inequality. \(\square\)

## 8.4 Theorem — primitive-to-option semi-MDP transfer

Let \(\mu\) be any admissible stationary meta-policy over a fixed option set, shared between the two tasks. Then
\[
|J_{\mathsf M}^{\mu}-J_{\mathsf N}^{\mu}|
\leq
\frac{\varepsilon_R^\omega}{1-\gamma}
+\frac{\gamma R\varepsilon_Q}{(1-\gamma)^2},
\]
where \(\varepsilon_R^\omega=\sup_{s,o}\varepsilon_R^{\omega_o}(s)\) and
\(\varepsilon_Q=\sup_{s,o}\min\{1,L_o\varepsilon_P\}\). If all options share duration cap \(L\), use \(\varepsilon_Q=\min\{1,L\varepsilon_P\}\).

**Proof.** The option-level semi-MDP Bellman operator is
\[
(T_q^\mu V)(s)
=\sum_o\mu(o\mid s)\left[
\bar r_q^{\omega_o}(s)
+\sum_{s',d}Q_q^{\omega_o}(s',d\mid s)\gamma^dV(s')
\right].
\]
Since \(d\geq1\), it is a contraction in sup norm with modulus at most \(\gamma\). The fixed point \(V_q^\mu\) lies in \([0,R/(1-\gamma)]\). Let
\(D=\|V_{\mathsf M}^\mu-V_{\mathsf N}^\mu\|_\infty\).
Subtract the two Bellman equations, add and subtract
\(T_{\mathsf M}^\mu V_{\mathsf N}^\mu\), and apply the triangle inequality. The option reward term is at most \(\varepsilon_R^\omega\). The contraction term is at most \(\gamma D\). For the option-kernel term, the function
\((s',d)\mapsto\gamma^dV_{\mathsf N}^\mu(s')\) lies in
\([0,\gamma R/(1-\gamma)]\), because \(d\geq1\). The TV expectation inequality and Lemma 8.2 bound this term by
\(\gamma R\varepsilon_Q/(1-\gamma)\). Therefore
\[
D\leq\varepsilon_R^\omega+\gamma D+
\frac{\gamma R\varepsilon_Q}{1-\gamma}.
\]
Rearranging gives the displayed bound. A common initial law cannot increase a sup-norm value difference. \(\square\)

If initial laws differ with \(d_{\rm TV}(\mu_{\mathsf M},\mu_{\mathsf N})\leq\varepsilon_\mu\), add \(R\varepsilon_\mu/(1-\gamma)\) to the bound. The proof fails if primitive transition discrepancies are not uniform on states/actions reachable by the option, if option termination or intra-option policy semantics change between tasks, if action/state histories are not aligned, or if duration is unbounded without a separate tail/coupling bound. The bounded-duration constant is therefore a substantive assumption, not a technical decoration.

## 8.5 Contradictory evidence and version transitions

Each evidence item has a key fixing task distribution, initial law, evaluation population, horizon, reward scale, policy/option definition, baseline, estimand, and model version. Different keys are non-comparable and are not averaged.

For two intervals \(C_1,C_2\) covering the same scalar target at levels \(1-\alpha_1\), \(1-\alpha_2\), their intersection covers on the joint-coverage event, which has probability at least \(1-\alpha_1-\alpha_2\). If they are disjoint, they cannot both contain the same scalar target, so the probability of a disjoint pair is at most \(\alpha_1+\alpha_2\). Mark the skill contested; freeze automatic replacement; retain both provenance records; request a new, independently valid evaluation. An overlapping pair is not automatically independent evidence.

## 9. Phase 05 conclusions and boundaries

The extraction theorem closes a concrete finite-dictionary skill-selection problem; it does not prove that an arbitrary trajectory contains a uniquely identifiable reusable skill. The per-decision OPE result improves the deterministic range bound but still requires finite horizon, support, known behaviour propensities, IID held-out episodes, and a finite candidate class for uniformity. The primitive-to-option theorem closes the previously missing bounded-duration coupling step, but it does not cover unbounded durations, semantic mismatch, or hidden task-specific option state. General offline RL beyond a finite policy dictionary requires concentrability/coverage or other regularity assumptions and may be impossible under unsupported actions.

## References added for this extension

- Precup, D., Sutton, R. S., and Singh, S. (2000). “Eligibility Traces for Off-Policy Policy Evaluation.” *Proceedings of ICML*.
- Waudby-Smith, I., Wu, L., Ramdas, A., Karampatziakis, N., and Mineiro, P. (2024). “Anytime-valid off-policy inference for contextual bandits.” *ACM/IMS Journal of Data Science*, 1(3). DOI: https://doi.org/10.1145/3643693.
- Sutton, R. S., Precup, D., and Singh, S. (1999). “Between MDPs and semi-MDPs: A framework for temporal abstraction in reinforcement learning.” *Artificial Intelligence*, 112(1–2), 181–211. DOI: https://doi.org/10.1016/S0004-3702(99)00052-1.
- Levine, S., Kumar, A., Tucker, G., and Fu, J. (2020). “Offline Reinforcement Learning: Tutorial, Review, and Perspectives on Open Problems.” arXiv:2005.01643. https://arxiv.org/abs/2005.01643.
- Zhu, C., Vanniasinghe, M., Chen, J., and Lee, C.-G. (2026). “Offline Discovery of Interpretable Skills from Multi-Task Trajectories.” arXiv:2602.01018. https://arxiv.org/abs/2602.01018.
- Harvey, D., Nangue Tasse, G., Rosman, B., Ingram, B., and James, S. (2026). “Unsupervised Hierarchical Skill Discovery.” *Proceedings of ICML*, PMLR 306, 40711–40737. https://proceedings.mlr.press/v306/harvey26a.html.


---

# 10. Doubly robust per-decision evaluation, effective sample size, and clipping

The per-decision importance-sampling estimator above is unbiased when the behaviour propensities are correct. A model-augmented version can retain unbiasedness under either a correct behaviour model or a correct target-policy value model.

## 10.1 Doubly robust score

Let \(\widehat b_t(a\mid h)\) be a behaviour-propensity model and let \(\widehat Q_t(h,a)\) be a fitted target-policy action-value model. The nuisance estimates are fitted on data independent of the held-out evaluation episodes and are fixed conditional on their training data. Define
\[
\widehat V_t(h)=\sum_a\pi_t(a\mid h)\widehat Q_t(h,a),
\qquad \widehat V_H=0,
\]
and assume
\[
0\leq\widehat Q_t(h,a),\widehat V_t(h)
\leq B_{H-t},\qquad
B_s=R\sum_{u=0}^{s-1}\gamma^u,\quad B_0=0.
\]
Assume target-support overlap for the fitted behaviour model:
\[
\widehat b_t(a\mid h)\geq\beta>0
\quad\text{whenever }\pi_t(a\mid h)>0.
\]
Define the fitted prefix ratio
\[
\widehat W_{0:t}^{\pi}
=\prod_{u=0}^t
\frac{\pi_u(A_u\mid h_u)}{\widehat b_u(A_u\mid h_u)}
\]
and the per-episode doubly robust score
\[
Z_{\mathrm{DR}}^\pi
=\widehat V_0(H_0)+
\sum_{t=0}^{H-1}\gamma^t\widehat W_{0:t}^\pi
\left[
R_t+\gamma\widehat V_{t+1}(H_{t+1})
-\widehat Q_t(H_t,A_t)
\right].
\]

### Lemma 10.1 — Doubly robust unbiasedness

Conditional on the nuisance-training data and under the common initial-history law, \(Z_{\mathrm{DR}}^\pi\) is unbiased for \(J_H^\pi\) if either:

1. \(\widehat b_t=b_t\) is the true behaviour propensity on target support for every \(t\); or
2. \(\widehat Q_t\) is the true finite-horizon target-policy Bellman action value, so that
   \[
   \mathbb E\!\left[
   R_t+\gamma\widehat V_{t+1}(H_{t+1})
   -\widehat Q_t(H_t,A_t)
   \mid H_t,A_t
   \right]=0.
   \]

**Proof.** Under condition 1, the prefix ratio is the true likelihood ratio from the behaviour trajectory prefix to the target-policy prefix. The expectation of the weighted residual at time \(t\) is therefore its target-policy expectation. Since
\(\mathbb E_\pi[\widehat Q_t(H_t,A_t)\mid H_t]=\widehat V_t(H_t)\),
the residual sum telescopes with \(\widehat V_0\), leaving the target return and terminal value zero.

Under condition 2, each residual has conditional mean zero given \(H_t,A_t\). The prefix ratio is measurable with respect to the trajectory history through \(A_t\), so every weighted residual has mean zero even if \(\widehat b\) is misspecified. Since the target value model is correct and the initial-history distribution is shared, \(\mathbb E[\widehat V_0(H_0)]=J_H^\pi\). Thus either nuisance model being correct is sufficient. \(\square\)

This is the finite-horizon sequential doubly robust property. It does not say that an arbitrary approximate value model and an arbitrary approximate propensity model yield no bias. When both are wrong, a separate product-of-nuisance-errors or direct bias bound is needed.

## 10.2 Uniform finite-class confidence bound

For every \(t\), the residual
\[
\delta_t=R_t+\gamma\widehat V_{t+1}(H_{t+1})
-\widehat Q_t(H_t,A_t)
\]
satisfies \(|\delta_t|\leq B_{H-t}\). The fitted prefix ratio is at most \(\beta^{-(t+1)}\). Consequently
\[
-D_{\mathrm{DR}}\leq Z_{\mathrm{DR}}^\pi
\leq B_H+D_{\mathrm{DR}},
\qquad
D_{\mathrm{DR}}=
\sum_{t=0}^{H-1}
\gamma^t\beta^{-(t+1)}B_{H-t}.
\]
The score range width is \(B_H+2D_{\mathrm{DR}}\).

Let \(\Pi^+\) be a fixed nonempty candidate class of size \(K^+\), and let \(n\) held-out episodes be IID from the common behaviour process. Conditional on all extraction and nuisance-training data, provided every policy satisfies at least one branch of Lemma 10.1, define
\[
\widehat J_{\mathrm{DR}}^\pi
=\frac1n\sum_{i=1}^n Z_{i,\mathrm{DR}}^\pi,\qquad
r_{\mathrm{DR}}=
(B_H+2D_{\mathrm{DR}})
\sqrt{\frac{\log(2K^+/\alpha)}{2n}}.
\]

### Theorem 10.2 — Uniform finite-class doubly robust OPE

With probability at least \(1-\alpha\),
\[
\forall\pi\in\Pi^+:
|\widehat J_{\mathrm{DR}}^\pi-J_H^\pi|
\leq r_{\mathrm{DR}}.
\]

**Proof.** Conditional on the independent training data, every estimator score is unbiased by Lemma 10.1, and the held-out episode scores are IID and lie in an interval of width \(B_H+2D_{\mathrm{DR}}\). Hoeffding's inequality gives two-sided failure probability at most \(\alpha/K^+\) for one policy. A union bound over the finite class proves the result. \(\square\)

The uniform result is finite-sample but can be conservative because \(D_{\mathrm{DR}}\) inherits the prefix-ratio range. Variance reduction from a good value model is not reflected in this worst-case Hoeffding radius; empirical Bernstein or martingale variance-adaptive intervals are possible further refinements.

## 10.3 Effective sample size is a diagnostic, not a coverage theorem

For nonnegative weights \(W_1,\ldots,W_n\) at a fixed prefix, define
\[
\operatorname{ESS}
=\frac{(\sum_{i=1}^n W_i)^2}{\sum_{i=1}^nW_i^2},
\]
with ESS set to zero if all weights vanish. ESS lies between one and \(n\) when at least one weight is positive. A low ESS indicates that a small number of episodes dominate the weighted estimate and that variance may be high. ESS is a descriptive diagnostic; it does not repair a support violation, prove unbiasedness, or by itself justify a confidence interval. Report ESS by time prefix and policy rather than only one trajectory-level number.

## 10.4 Clipping and its explicit bias charge

For the per-decision estimator, clip each prefix weight at a predetermined cap \(c_t>0\):
\[
Z_{\mathrm{clip}}^\pi
=\sum_{t=0}^{H-1}\gamma^t
\min\{W_{0:t}^\pi,c_t\}R_t.
\]
Since rewards are nonnegative,
\[
0\leq J_H^\pi-\mathbb E_b[Z_{\mathrm{clip}}^\pi]
=\sum_{t=0}^{H-1}\gamma^t
\mathbb E_b[(W_{0:t}^\pi-c_t)_+R_t]
\leq R\sum_{t=0}^{H-1}\gamma^t
\mathbb E_b[(W_{0:t}^\pi-c_t)_+].
\]
If an independently justified upper bound \(b_{\mathrm{clip}}\) is available for the final expression, the interval radius must be enlarged by \(b_{\mathrm{clip}}\). The clipped score has deterministic range at most
\(R\sum_t\gamma^t c_t\), so its stochastic Hoeffding radius can be smaller, but the clipping-bias term cannot be omitted. Estimating the tail term on the same held-out outcomes requires another valid confidence argument or a separate calibration sample.

This makes the variance/bias tradeoff explicit: un-clipped IS has a larger range but exact change-of-measure expectation; clipping reduces the range but introduces a nonnegative bias. Self-normalized importance sampling is also generally biased at finite sample sizes and requires its own finite-sample analysis.

## 10.5 Demonstrations and inverse-reward identifiability

A demonstration corpus can be used to construct or narrow a finite policy dictionary, including hierarchical options. However, inverse reinforcement learning attempts to infer a reward/utility function from behaviour, and that reward is generally not unique without restrictions: multiple reward functions, including potential-based shaping transformations, can rationalize the same optimal policy or demonstrations. Thus RAIA defines the reusable skill as an executable policy/controller with provenance and validation, not as a uniquely identified latent reward. Demonstrations may propose candidates; independent causal and target-task evaluation must certify them. A fixed dictionary learned using demonstrations may be used for the preceding extraction theorem only if it is frozen independently of the held-out validation sample.

## References added for this extension

- Jiang, N. and Li, L. (2016). “Doubly Robust Off-policy Value Evaluation for Reinforcement Learning.” *Proceedings of the 33rd International Conference on Machine Learning*, PMLR 48, 652–661. https://proceedings.mlr.press/v48/jiang16.html.
- Thomas, P. S. and Brunskill, E. (2016). “Data-Efficient Off-Policy Policy Evaluation for Reinforcement Learning.” *Proceedings of the 33rd International Conference on Machine Learning*, PMLR 48, 2139–2148. https://proceedings.mlr.press/v48/thomasa16.html.
- Ng, A. Y. and Russell, S. J. (2000). “Algorithms for Inverse Reinforcement Learning.” *Proceedings of the 17th International Conference on Machine Learning*, 663–670. Morgan Kaufmann.
- Ziebart, B. D., Maas, A., Bagnell, J. A. and Dey, A. (2008). “Maximum Entropy Inverse Reinforcement Learning.” *Proceedings of the 23rd AAAI Conference on Artificial Intelligence*, 1433–1438. DOI: https://doi.org/10.1184/r1/6555512.
