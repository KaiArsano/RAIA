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
