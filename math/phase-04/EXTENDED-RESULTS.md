# Phase 04 — Extended Results: Partial Identification and Anytime-Valid Causal Validation

**Scope:** These are additional paper-level results for finite-alphabet models, arbitrary measurable observation spaces with finite or countable pre-registered bounded test families, and predictable randomized assignment. The methods-of-types result is specific to finite alphabets; the bounded-moment results do not require a finite alphabet but retain the explicit test-family restriction. These results do not claim identification under arbitrary latent confounding, graph misspecification, interference, or nonstationary observational sampling.

## 1. Typed causal experience record

An experience used for causal validation is recorded as
\[
Z_i=(H_i,A_i,O_i,Y_i),
\]
where \(H_i\) is the pre-action history and context, \(A_i\) is the selected action or intervention, \(O_i\) is the subsequent observation, and \(Y_i\) is a separately recorded outcome. When both \(O_i\) and \(Y_i\) exist, their joint law is evidence; one is not silently substituted for the other.

A causal lesson is keyed by
\[
\kappa=(\mathsf{population},\mathsf{intervention},\mathsf{estimand},
\mathsf{horizon},\mathsf{outcome\ scale},\mathsf{context},
\mathsf{model\ version}).
\]
Its record contains the candidate SCM class, estimand, data, provenance, and validation state. Evidence with a different key is not pooled.

## 2. Partial identification under uncertain causal models

Let \(\mathcal Z\) be a finite observable alphabet with \(d=|\mathcal Z|\). Let \(\mathfrak M\) be a declared set of candidate SCMs. Every \(M\in\mathfrak M\) induces an observational distribution \(p_M\in\Delta(\mathcal Z)\) and an estimand \(\psi(M)\) for one fixed intervention, population, and horizon.

For an observational law \(P\), define
\[
\Psi(P;\mathfrak M)=\{\psi(M):M\in\mathfrak M,\ p_M=P\}.
\]
The effect is point-identified relative to \(\mathfrak M\) exactly when this set is a singleton. Otherwise it is partially identified, with sharp endpoints
\[
\underline\psi(P)=\inf\Psi(P;\mathfrak M),\qquad
\overline\psi(P)=\sup\Psi(P;\mathfrak M).
\]

### Proposition 2.1 — Monotonicity of nested sensitivity classes

If \(\mathfrak M_{\Gamma_1}\subseteq\mathfrak M_{\Gamma_2}\), then
\[
\Psi(P;\mathfrak M_{\Gamma_1})
\subseteq\Psi(P;\mathfrak M_{\Gamma_2}).
\]
Consequently, the lower endpoint cannot increase and the upper endpoint cannot decrease as the allowed model class expands.

**Proof.** Every model admissible in the smaller class remains admissible in the larger class. Taking the image under the same estimand map, subject to the same observational-law constraint, preserves set inclusion. The endpoint claims follow from the definitions of infimum and supremum. \(\square\)

This does not select a sensitivity model or calibrate its parameter. The class \(\mathfrak M_\Gamma\) must be substantively specified.

## 3. Finite-alphabet model confidence sets

Assume \(Z_1,\ldots,Z_n\) are IID from \(p_{M_0}\) for a true \(M_0\in\mathfrak M\). Let \(\widehat p_n\) be the empirical distribution and use natural logarithms in
\[
D_{\mathrm{KL}}(q\Vert p)=\sum_{z\in\mathcal Z}q(z)\log\frac{q(z)}{p(z)},
\]
with \(0\log(0/p)=0\) and positive mass against zero mass giving \(+\infty\).

For \(0<\alpha_n<1\), define
\[
\varepsilon_n(\alpha_n)
=\frac{d\log(n+1)+\log(1/\alpha_n)}{n},\qquad
\mathcal C_n=\{M\in\mathfrak M:
D_{\mathrm{KL}}(\widehat p_n\Vert p_M)\leq\varepsilon_n(\alpha_n)\}.
\]
If \(\mathcal C_n\) is empty, define \(\widetilde{\mathcal C}_n=\mathfrak M\); otherwise set \(\widetilde{\mathcal C}_n=\mathcal C_n\). This fallback ensures non-emptiness and only widens the set.

### Theorem 3.1 — Finite-alphabet model-set coverage

Under the IID finite-alphabet assumption,
\[
\Pr\{M_0\in\widetilde{\mathcal C}_n\}\geq1-\alpha_n.
\]

**Proof.** The method-of-types inequality gives
\[
\Pr\!\left\{D_{\mathrm{KL}}(\widehat p_n\Vert p_{M_0})>\epsilon\right\}
\leq(n+1)^d e^{-n\epsilon}.
\]
At \(\epsilon=\varepsilon_n(\alpha_n)\), the right side equals \(\alpha_n\). On the complementary event \(M_0\in\mathcal C_n\), and hence \(M_0\in\widetilde{\mathcal C}_n\). If the raw set is empty, the fallback is the full class and contains \(M_0\). \(\square\)

If \(\mathfrak M\) is a union of candidate graph classes, coverage requires the true SCM to belong to that union. It does not protect against a misspecified class.

### Corollary 3.2 — Confidence interval for a partially identified effect

For finite \(\mathfrak M\), let
\[
C_n^\psi=
\left[\min_{M\in\widetilde{\mathcal C}_n}\psi(M),
      \max_{M\in\widetilde{\mathcal C}_n}\psi(M)\right].
\]
Then
\[
\Pr\{\Psi(p_{M_0};\mathfrak M)\subseteq C_n^\psi\}\geq1-\alpha_n.
\]

**Proof.** On the event in Theorem 3.1, every model satisfying \(p_M=p_{M_0}\) has exactly the same KL divergence from \(\widehat p_n\) as \(M_0\), so every such model lies in \(\mathcal C_n\). Their estimand values are therefore between the minimum and maximum over \(\widetilde{\mathcal C}_n\). \(\square\)

This is an outer confidence interval for the identified set, not a point estimate.

## 4. Anytime validity across repeated looks

Choose
\[
\alpha_n=\frac{\alpha}{n(n+1)},\qquad
\sum_{n=1}^{\infty}\alpha_n=\alpha.
\]

### Corollary 4.1 — Time-uniform model-set coverage

Under the assumptions of Theorem 3.1,
\[
\Pr\{\forall n\geq1,\ M_0\in\widetilde{\mathcal C}_n\}\geq1-\alpha.
\]

**Proof.** At each fixed \(n\), noncoverage has probability at most \(\alpha_n\). The union bound over all positive integers gives total noncoverage probability at most \(\sum_n\alpha_n=\alpha\). No independence between successive looks is needed. \(\square\)

For lessons indexed in advance by \(j\), allocate
\[
\alpha_{j,n}=\frac{\alpha}{j(j+1)n(n+1)}.
\]
The double sum over lessons and looks is \(\alpha\). A newly created lesson must receive its budget before its evaluation outcomes are examined. An ordinary fixed-time interval repeatedly inspected is not an anytime-valid confidence sequence.

## 5. Predictable randomized assignment

A second route handles adaptive randomized assignment and is distinct from the IID observational model above. Let \((\mathcal F_i)\) be a filtration. Before assignment \(i\), the unit and its potential outcomes \(Y_i(0),Y_i(1)\in[0,1]\) and propensity \(p_i\) are \(\mathcal F_{i-1}\)-measurable. Conditional on \(\mathcal F_{i-1}\), draw \(A_i\sim\mathrm{Bernoulli}(p_i)\), with known predictable propensity
\[
\eta\leq p_i\leq1-\eta,\qquad 0<\eta\leq\tfrac12.
\]
Assume consistency and no interference. Put
\[
Y_i=A_iY_i(1)+(1-A_i)Y_i(0),\quad
W_i=\frac{A_iY_i}{p_i}-\frac{(1-A_i)Y_i}{1-p_i},\quad
\tau_i=Y_i(1)-Y_i(0).
\]
Then
\[
\mathbb E[W_i\mid\mathcal F_{i-1}]=\tau_i.
\]
Conditionally, \(W_i\) lies in
\[
\left[-\frac{Y_i(0)}{1-p_i},\frac{Y_i(1)}{p_i}\right],
\]
whose width is \(1/[p_i(1-p_i)]\leq L_\eta:=1/[\eta(1-\eta)]\). Thus \(W_i-\tau_i\) is a martingale difference with conditional range width at most \(L_\eta\).

### Theorem 5.1 — Anytime-valid confidence sequence for the running SATE

Let
\[
\widehat\tau_n=\frac1n\sum_{i=1}^nW_i,\qquad
\bar\tau_n=\frac1n\sum_{i=1}^n\tau_i,
\]
and define
\[
\alpha_n=\frac{\alpha}{n(n+1)},\qquad
r_n=L_\eta\sqrt{\frac{\log(2/\alpha_n)}{2n}},\qquad
C_n=[\widehat\tau_n-r_n,\widehat\tau_n+r_n].
\]
Then
\[
\Pr\{\forall n\geq1,\ \bar\tau_n\in C_n\}\geq1-\alpha.
\]

**Proof.** Conditional Hoeffding–Azuma for martingale differences with predictable conditional range width at most \(L_\eta\) gives
\[
\Pr\!\left\{\left|\sum_{i=1}^n(W_i-\tau_i)\right|\geq nr\right\}
\leq2\exp\!\left(-\frac{2nr^2}{L_\eta^2}\right).
\]
At \(r=r_n\), this is at most \(\alpha_n\). Since
\(\widehat\tau_n-\bar\tau_n=n^{-1}\sum_i(W_i-\tau_i)\), a union bound over \(n\) yields the result. \(\square\)

The target is the running finite-population average \(\bar\tau_n\), which can change with \(n\). If all \(\tau_i\) equal a common \(\tau\), this also covers that fixed effect. The theorem does not assert that a changing running average is one fixed estimand.

For a pre-indexed countable lesson family, one may allocate
\(\alpha_{j,n}=\alpha/[j(j+1)n(n+1)]\), provided every stream retains the conditional randomization premise. Unknown propensities, interference, invalid filtration choices, and unbounded scores require other arguments.

## 6. Decision rule

For a pre-specified threshold \(\lambda\), and a valid interval \([L_n,U_n]\), use
\[
L_n>\lambda\Rightarrow\text{accept},\qquad
U_n<\lambda\Rightarrow\text{reject},\qquad
L_n\leq\lambda\leq U_n\Rightarrow\text{abstain}.
\]
On the simultaneous coverage event, false acceptance and false rejection at every look are excluded. The method-of-types route and predictable-randomization route remain separate models and must not be blended without a joint probability argument.

## 7. Boundaries and references

Open: continuous/high-dimensional observational laws without a finite candidate representation; calibrated hidden-confounding sensitivity models; unknown propensities; interference; delayed outcomes requiring another filtration; and a misspecified candidate graph class. The method-of-types and martingale inequalities here are paper proofs, not newly Lean-checked theorems.

References:
- Howard, S. R., Ramdas, A., McAuliffe, J., and Sekhon, J. (2021). “Time-uniform, nonparametric, nonasymptotic confidence sequences.” *Annals of Statistics* 49(2), 1055–1080. [DOI 10.1214/20-AOS1991](https://doi.org/10.1214/20-AOS1991).
- Cook, T., Mishler, A., and Ramdas, A. (2024). “Semiparametric Efficient Inference in Adaptive Experiments.” [DOI 10.48550/arXiv.2311.18274](https://doi.org/10.48550/arXiv.2311.18274).
- Waudby-Smith, I., Wu, L., Ramdas, A., Karampatziakis, N., and Mineiro, P. (2024). “Anytime-valid off-policy inference for contextual bandits.” [DOI 10.1145/3643693](https://doi.org/10.1145/3643693).
- Cover, T. M., and Thomas, J. A. (2006). *Elements of Information Theory*, 2nd ed. Wiley.


---

# 8. Continuous observation spaces and bounded-moment confidence regions

The finite-alphabet method-of-types theorem above is useful for exact finite models, but the causal-observation space in Phase 04 need not be finite. The following construction removes the finite-alphabet and finite-candidate-model requirements. It retains a finite, pre-registered set of bounded test functions; this is an explicit complexity restriction, not a claim of uniform coverage over every measurable set.

## 8.1 Measurable setup

Let \((\mathcal Z,\mathcal A)\) be an arbitrary measurable observable-record space. The record can include context, intervention/action, a separately recorded observation, and a separately recorded outcome. Let \(\mathfrak M\ne\varnothing\) be an arbitrary declared class of candidate SCMs. Each \(M\in\mathfrak M\) induces an observed-data law \(P_M\) on \((\mathcal Z,\mathcal A)\) and a causal estimand \(\psi(M)\in[\psi_-,\psi_+]\), where the finite bounds \(\psi_-,\psi_+\) are declared before the data are examined.

Fix measurable functions
\[
\phi_1,\ldots,\phi_m:\mathcal Z\longrightarrow[0,1],
\qquad m\geq1,
\]
before observing the evaluation sample. These functions can be bounded indicators or bounded moments of continuous observations. Define
\[
\mu_j(M)=\mathbb E_{P_M}[\phi_j(Z)],\qquad
\widehat\mu_{j,n}=\frac1n\sum_{i=1}^n\phi_j(Z_i).
\]
The finite vector \((\mu_1(M),\ldots,\mu_m(M))\) is a moment signature of model \(M\). Two observationally equivalent models necessarily have the same moment signature.

## 8.2 Theorem — bounded-moment confidence region for an arbitrary SCM class

Assume \(Z_1,\ldots,Z_n\) are IID from an observational law \(P_0=P_{M_0}\) for some \(M_0\in\mathfrak M\). For a preallocated level \(\alpha_n\in(0,1)\), set
\[
r_n(\alpha_n,m)
=\sqrt{\frac{\log(2m/\alpha_n)}{2n}},
\]
and define
\[
\mathcal C_n
=\left\{M\in\mathfrak M:
\max_{1\leq j\leq m}
|\mu_j(M)-\widehat\mu_{j,n}|
\leq r_n(\alpha_n,m)\right\}.
\]
If \(\mathcal C_n=\varnothing\), replace it by the full class \(\mathfrak M\). Then
\[
\Pr\{M_0\in\widetilde{\mathcal C}_n\}\geq1-\alpha_n.
\]

**Proof.** For each fixed \(j\), the variables \(\phi_j(Z_i)\) are IID and lie in \([0,1]\). Hoeffding's inequality gives
\[
\Pr\{|\widehat\mu_{j,n}-\mu_j(M_0)|>r\}
\leq2e^{-2nr^2}.
\]
At \(r=r_n(\alpha_n,m)\), the right-hand side is \(\alpha_n/m\). A union bound over the \(m\) pre-registered functions gives
\[
\Pr\!\left\{
\max_j|\widehat\mu_{j,n}-\mu_j(M_0)|>r_n
\right\}\leq\alpha_n.
\]
On the complementary event, \(M_0\in\mathcal C_n\). The empty-set fallback replaces the set by \(\mathfrak M\), which also contains \(M_0\). This proves the coverage statement. \(\square\)

The theorem allows an arbitrary measurable observation space and an infinite or nonparametric candidate SCM class. Its complexity control is the finite, pre-registered moment signature. It does not claim that finitely many moments identify the full observational law.

## 8.3 Corollary — outer confidence interval for a partially identified causal effect

For the exact observational law \(P_0\), define the identified set
\[
\Psi(P_0;\mathfrak M)
=\{\psi(M):M\in\mathfrak M,\ P_M=P_0\}.
\]
Define
\[
C_n^\psi=
\left[
\inf_{M\in\widetilde{\mathcal C}_n}\psi(M),
\sup_{M\in\widetilde{\mathcal C}_n}\psi(M)
\right].
\]
Then
\[
\Pr\{\Psi(P_0;\mathfrak M)\subseteq C_n^\psi\}\geq1-\alpha_n.
\]

**Proof.** On the coverage event of Theorem 8.2, \(M_0\in\widetilde{\mathcal C}_n\). Every \(M\) with \(P_M=P_0\) has exactly the same expectation of each \(\phi_j\) as \(M_0\); hence it satisfies every defining inequality of \(\mathcal C_n\). Thus every model in the exact observational equivalence class is in the confidence model set. Applying the estimand map and taking its infimum and supremum yields the interval inclusion. The fallback only enlarges the set. \(\square\)

For an arbitrary uncountable candidate class, interpret the interval endpoints and the displayed interval-coverage event under an appropriate measurability/selection condition, or use outer probability. This regularity is automatic for a finite candidate class and for a countable class with measurable model-wise estimands. The model-membership coverage statement of Theorem 8.2 itself is a finite intersection of measurable bounded-moment events and does not, by itself, guarantee measurability of an uncountable infimum or supremum.

This is an outer interval for the entire identified set, not a point estimator. It may be conservative when the test functions do not distinguish models that imply different effects. Its width is meaningful only relative to the declared model class and test-function family.

## 8.4 Corollary — bounded observational contamination and approximate model classes

There are two distinct ways to account for mismatch between the validation sample, a target observational law, and the declared SCM class. The discrepancy terms must correspond to the stated links in the triangle inequality; a direct discrepancy must not be counted again as two separate margins.

Let
\[
r_n=\sqrt{\frac{\log(2m/\alpha_n)}{2n}}
\]
be the base bounded-moment radius from Theorem 8.2.

**Case A — target observational law is represented exactly.** Suppose the evaluation records are IID from \(P_{\rm obs}\), the target observational law is \(P_0=P_{M_0}\) for some \(M_0\in\mathfrak M\), and an externally justified bound satisfies
\[
\max_{j\leq m}
|\mathbb E_{P_{\rm obs}}\phi_j-\mathbb E_{P_0}\phi_j|
\leq\varepsilon_{\rm obs}.
\]
Define the enlarged confidence model set
\[
\mathcal C_{n,\varepsilon}
=\left\{M\in\mathfrak M:
\max_{j\leq m}|\mu_j(M)-\widehat\mu_{j,n}|
\leq r_n+\varepsilon_{\rm obs}\right\},
\]
with the same empty-set fallback to \(\mathfrak M\). Hoeffding's inequality and the discrepancy bound give
\[
\Pr\{M_0\in\widetilde{\mathcal C}_{n,\varepsilon}\}\geq1-\alpha_n.
\]
The corresponding outer estimand interval is
\[
C_{n,\varepsilon}^\psi
=\left[
\inf_{M\in\widetilde{\mathcal C}_{n,\varepsilon}}\psi(M),
\sup_{M\in\widetilde{\mathcal C}_{n,\varepsilon}}\psi(M)
\right].
\]
Under the endpoint-measurability condition after Corollary 8.3,
\[
\Pr\{\Psi(P_0;\mathfrak M)\subseteq C_{n,\varepsilon}^\psi\}
\geq1-\alpha_n.
\]

**Case B — target law has an approximate representative in the model class.** Suppose the evaluation records are IID from \(P_{\rm obs}\), there is an \(M^\star\in\mathfrak M\) and a declared total moment-discrepancy bound
\[
\max_{j\leq m}
|\mathbb E_{P_{\rm obs}}\phi_j-\mu_j(M^\star)|
\leq\delta_{\rm total},
\]
and the scientific estimand discrepancy is separately calibrated:
\[
|\psi(M^\star)-\psi_{\rm true}|\leq\kappa_{\rm model}.
\]
Define
\[
\mathcal C_{n,\delta}
=\left\{M\in\mathfrak M:
\max_{j\leq m}|\mu_j(M)-\widehat\mu_{j,n}|
\leq r_n+\delta_{\rm total}\right\},
\]
again replacing an empty set by the full class \(\mathfrak M\). The robust estimand interval is
\[
C_{n,\rm robust}^\psi
=\left[
\inf_{M\in\widetilde{\mathcal C}_{n,\delta}}\psi(M)-\kappa_{\rm model},
\sup_{M\in\widetilde{\mathcal C}_{n,\delta}}\psi(M)+\kappa_{\rm model}
\right].
\]
Subject to the endpoint-measurability qualification after Corollary 8.3,
\[
\Pr\{\psi_{\rm true}\in C_{n,\rm robust}^\psi\}\geq1-\alpha_n.
\]

**Proof.** In Case A, the empirical moment error relative to \(P_{\rm obs}\) is at most \(r_n\) simultaneously for the fixed test family with probability at least \(1-\alpha_n\). Adding the externally bounded discrepancy from \(P_{\rm obs}\) to \(P_0\) places \(M_0\) in \(\widetilde{\mathcal C}_{n,\varepsilon}\).

In Case B, Hoeffding bounds the empirical moment error relative to \(P_{\rm obs}\) by \(r_n\). Adding the single total discrepancy \(\delta_{\rm total}\) places \(M^\star\) in \(\widetilde{\mathcal C}_{n,\delta}\). The outer interval then contains \(\psi(M^\star)\) on the coverage event, and the separately calibrated \(\kappa_{\rm model}\) margin expands it to include \(\psi_{\rm true}\). \(\square\)

If the Case B total discrepancy is itself decomposed into two independently justified bounds,
\[
\max_j|\mathbb E_{P_{\rm obs}}\phi_j-\mathbb E_{P_0}\phi_j|
\leq\varepsilon_{\rm obs},
\qquad
\max_j|\mathbb E_{P_0}\phi_j-\mu_j(M^\star)|
\leq\delta_{\rm model},
\]
then one may set \(\delta_{\rm total}=\varepsilon_{\rm obs}+\delta_{\rm model}\). Do not add \(\varepsilon_{\rm obs}\) again if \(\delta_{\rm total}\) already bounds the direct discrepancy between \(P_{\rm obs}\) and \(M^\star\).

The calibration terms must be justified independently. No data-only procedure can infer an unrestricted hidden-confounding or model-misspecification bound without additional assumptions. A sensitivity parameter is not made valid by being included in notation.

## 8.5 Repeated looks and multiple causal lessons

For an arbitrary countable set of lesson indices \(j\in\mathbb N\) and sample looks \(n\in\mathbb N\), choose
\[
\alpha_{j,n}=\frac{\alpha}{j(j+1)n(n+1)}.
\]
Since \(\sum_{j\geq1}1/[j(j+1)]=1\) and \(\sum_{n\geq1}1/[n(n+1)]=1\), the total allocated error is \(\alpha\). Applying Theorem 8.2 to each pre-specified lesson/look and using a countable union bound gives simultaneous coverage at least \(1-\alpha\). A newly selected lesson must receive its error budget before its evaluation outcomes are inspected. If the test functions or candidate class are themselves selected adaptively using the same outcomes, this fixed-family argument does not apply; use a separate holdout or a proved adaptive empirical-process bound.

# 9. Superpopulation ATE under adaptive predictable randomization

The finite-population result in Section 5 targets the running finite-population
average \(\bar\tau_n\). This section treats the distinct fixed target
\[
\tau_{\rm pop}=\mathbb E[Y(1)-Y(0)]
\]
for a sequence of fresh IID units. The propensity may adapt to the current
pre-treatment context and to the previous history.

## 9.1 Assumptions and decomposition

Let
\[
(X_i,Y_i(0),Y_i(1))_{i\geq1}
\]
be IID from a fixed unit-population law, with \(Y_i(a)\in[0,1]\). Each new
unit is independent of the past filtration \(\mathcal F_{i-1}\). Its context
\(X_i\) is observed before treatment. A known propensity
\[
e_i=e_i(\mathcal F_{i-1},X_i)
\]
is measurable before assignment and satisfies
\[
\eta\leq e_i\leq1-\eta,\qquad 0<\eta\leq\tfrac12.
\]
Conditional on \(\mathcal F_{i-1},X_i,Y_i(0),Y_i(1)\), assignment
\(A_i\sim\operatorname{Bernoulli}(e_i)\) is randomized independently of the
potential outcomes. Assume consistency and no interference.

For the observed outcome \(Y_i=Y_i(A_i)\), define
\[
W_i=\frac{A_iY_i}{e_i}
-\frac{(1-A_i)Y_i}{1-e_i},\qquad
\tau_i=Y_i(1)-Y_i(0).
\]
Let
\[
\mathcal G_i
=\sigma(\mathcal F_{i-1},X_i,Y_i(0),Y_i(1)),\qquad
R_i=W_i-\tau_i,\qquad
U_i=\tau_i-\tau_{\rm pop}.
\]
The filtration \(\mathcal G_i\) contains the fresh unit and all pre-assignment
information, but not the randomized assignment \(A_i\).

Conditional randomization gives
\[
\mathbb E[R_i\mid\mathcal G_i]=0.
\]
Given \(\mathcal G_i\), the score \(W_i\) has support in
\[
\left[-\frac{Y_i(0)}{1-e_i},\frac{Y_i(1)}{e_i}\right].
\]
The width of this interval is at most
\[
\frac{Y_i(1)}{e_i}+\frac{Y_i(0)}{1-e_i}
\leq\frac1{e_i}+\frac1{1-e_i}
=\frac1{e_i(1-e_i)}
\leq c_\eta:=\frac1{\eta(1-\eta)}.
\]
Subtracting \(\tau_i\) does not change the width. Thus \(R_i\), conditionally
on \(\mathcal G_i\), is mean-zero and has range width at most \(c_\eta\).

The unit-level effect \(\tau_i\) belongs to \([-1,1]\). Fresh IID sampling
implies
\[
\mathbb E[U_i\mid\mathcal F_{i-1}]=0
\]
and its conditional range width is at most \(2\). The two terms \(R_i\) and
\(U_i\) need not be independent; the proof below uses conditional
expectation and does not assume their independence.

## 9.2 Theorem — anytime-valid confidence sequence for the superpopulation ATE

Define
\[
\widehat\tau_n=\frac1n\sum_{i=1}^nW_i,\qquad
\alpha_n=\frac{\alpha}{n(n+1)},\qquad
s_\eta=\sqrt{c_\eta^2+4}.
\]
Then
\[
\Pr\left\{\forall n\geq1:
\tau_{\rm pop}\in
[\widehat\tau_n-r_n,\widehat\tau_n+r_n]\right\}
\geq1-\alpha,
\]
where
\[
r_n=s_\eta\sqrt{\frac{\log(2/\alpha_n)}{2n}}.
\]

**Proof.** Hoeffding's lemma applied conditionally to the centered bounded
randomization residual gives, for every \(\lambda\in\mathbb R\),
\[
\mathbb E[\exp(\lambda R_i)\mid\mathcal G_i]
\leq\exp\left(\frac{\lambda^2c_\eta^2}{8}\right).
\]
The fresh unit is independent of \(\mathcal F_{i-1}\), and
\(\tau_i\in[-1,1]\) with mean \(\tau_{\rm pop}\). A second conditional
application of Hoeffding's lemma therefore gives
\[
\mathbb E[\exp(\lambda U_i)\mid\mathcal F_{i-1}]
\leq\exp\left(\frac{\lambda^2\,4}{8}\right).
\]
Because \(U_i\) is \(\mathcal G_i\)-measurable, the tower property combines
these bounds without an independence assumption between the two terms:
\[
\begin{aligned}
\mathbb E[\exp(\lambda(W_i-\tau_{\rm pop}))\mid\mathcal F_{i-1}]
&=\mathbb E[\exp(\lambda U_i)
 \mathbb E[\exp(\lambda R_i)\mid\mathcal G_i]
 \mid\mathcal F_{i-1}]\\
&\leq
\exp\left(\frac{\lambda^2c_\eta^2}{8}\right)
\mathbb E[\exp(\lambda U_i)\mid\mathcal F_{i-1}]\\
&\leq\exp\left(\frac{\lambda^2(c_\eta^2+4)}{8}\right).
\end{aligned}
\]
Iterating the conditional moment-generating-function inequality yields
\[
\mathbb E\exp\left(
\lambda\sum_{i=1}^n(W_i-\tau_{\rm pop})\right)
\leq
\exp\left(\frac{n\lambda^2s_\eta^2}{8}\right).
\]
Chernoff's method, applied to both tails and optimized over
\(\lambda\), gives
\[
\Pr\{|\widehat\tau_n-\tau_{\rm pop}|\geq r\}
\leq2\exp\left(-\frac{2nr^2}{s_\eta^2}\right).
\]
At \(r=r_n\), the right-hand side is \(\alpha_n\). Since
\(\sum_{n\geq1}\alpha_n=\alpha\), the union bound over all positive integer
looks proves the simultaneous coverage statement. \(\square\)

The confidence sequence remains valid for context-adaptive predictable
assignment. Its radius accounts separately for treatment-randomization
variation and for IID unit-to-unit treatment-effect heterogeneity. It targets
the fixed \(\tau_{\rm pop}\), not the running finite-population average.

## 9.3 Counterexample to the former direct-range proof step

The bound \(c_\eta\) is the conditional range width of \(W_i-\tau_i\)
given \(\mathcal G_i\). It is not, in general, the range width of
\(W_i-\tau_{\rm pop}\) conditional only on \(\mathcal F_{i-1}\).

For an exact example, take \(\eta=1/4\), let \(X\) be equally likely to be
zero or one, and specify
\[
(Y(0),Y(1))=
\begin{cases}
(0,1),&X=0,\\
(1,0),&X=1.
\end{cases}
\qquad
e(X)=
\begin{cases}
1/4,&X=0,\\
3/4,&X=1.
\end{cases}
\]
The population effect is \(\tau_{\rm pop}=0\). The observed HT score has
\[
\Pr(W=4)=\tfrac18,\qquad
\Pr(W=-4)=\tfrac18,\qquad
\Pr(W=0)=\tfrac34.
\]
Its support width is \(8\), whereas
\[
c_\eta=\frac1{(1/4)(3/4)}=\frac{16}{3}<8.
\]
Thus the former proof's direct application of a \(c_\eta\) range bound to
\(W_i-\tau_{\rm pop}\) at the past filtration was invalid. This example
identifies a proof gap; by itself it does not establish that the former
numerical coverage claim was false. The replacement proof above establishes
a valid, more conservative radius using \(s_\eta=\sqrt{c_\eta^2+4}\).

# 10. Phase 04 decision rule and interpretation

For each lesson, retain the tuple
\[
(\kappa,\mathfrak M,\psi,\{\phi_j\}_{j=1}^m,
C_n^\psi,\mathcal P,\mathsf{state}),
\]
where the key \(\kappa\) fixes target population, intervention, outcome, context, horizon and model version, and \(\mathcal P\) stores evidence lineage. Given a pre-specified threshold \(\lambda\), accept only if the robust lower endpoint exceeds \(\lambda\), reject only if the robust upper endpoint is below \(\lambda\), and otherwise abstain. A causal label is not promoted merely because an observational correlation is large.

The confidence results above control statistical error conditional on the declared model/feature/contamination assumptions. They do not prove those assumptions, identify individual counterfactuals from a single observed outcome, or infer arbitrary latent causal structure from observational data alone.

## References added for this extension

- Hoeffding, W. (1963). “Probability inequalities for sums of bounded random variables.” *Journal of the American Statistical Association*, 58(301), 13–30. DOI: https://doi.org/10.1080/01621459.1963.10500830.
- Canay, I. A., and Shaikh, A. M. (2016). “Practical and theoretical advances in inference for partially identified models.” *Advances in Economics and Econometrics*, Tenth World Congress, Vol. 1. Cambridge University Press. (Finite moment-inequality inference; the present bounded-moment Hoeffding construction is a simple nonasymptotic outer-region specialization.)
- Frauen, D., Melnychuk, V., and Feuerriegel, S. (2023). “Sharp Bounds for Generalized Causal Sensitivity Analysis.” *NeurIPS 36*. DOI: https://doi.org/10.52202/075280-1765.
- Dorn, J., Guo, K., and Kallus, N. (2025). “Doubly-Valid/Doubly-Sharp Sensitivity Analysis for Causal Inference with Unmeasured Confounding.” *Journal of the American Statistical Association*, 120(549), 331–342. DOI: https://doi.org/10.1080/01621459.2024.2335588.
- McClean, A., Branson, Z., and Kennedy, E. H. (2026). “Calibrated sensitivity models.” *Biometrika*, 113(2), asag001. DOI: https://doi.org/10.1093/biomet/asag001.
- Melnychuk, V., Frauen, D., and Feuerriegel, S. (2023). “Partial Counterfactual Identification of Continuous Outcomes with a Curvature Sensitivity Model.” *NeurIPS 36*. DOI: https://doi.org/10.52202/075280-1390.
- Howard, S. R., Ramdas, A., McAuliffe, J., and Sekhon, J. (2021). “Time-uniform, nonparametric, nonasymptotic confidence sequences.” *The Annals of Statistics*, 49(2), 1055–1080. DOI: https://doi.org/10.1214/20-AOS1991.


---

# 11. Countably infinite pre-registered test families

A finite test family is not essential if the system is willing to pre-register a countable family and allocate error over its members. This remains valid on an arbitrary measurable observation space and avoids assuming a finite alphabet.

Let \(\mathcal F=\{\phi_j:j\in\mathbb N\}\) be a countable class of measurable functions \(\phi_j:\mathcal Z\to[0,1]\), fixed before observing the validation sample. Choose deterministic weights \(\omega_j>0\) with \(\sum_{j=1}^{\infty}\omega_j=1\). Define
\[
r_{j,n}=
\sqrt{\frac{\log(2/(\alpha_n\omega_j))}{2n}},
\qquad
\mathcal C_n^\infty=
\left\{M\in\mathfrak M:
\forall j\geq1,\
|\mu_j(M)-\widehat\mu_{j,n}|\leq r_{j,n}
\right\}.
\]

### Theorem 11.1 — Countable-test confidence-region coverage

If the evaluation records are IID from \(P_{M_0}\) for some \(M_0\in\mathfrak M\), then
\[
\Pr\{M_0\in\widetilde{\mathcal C}_n^\infty\}\geq1-\alpha_n,
\]
where an empty raw confidence set is replaced by the full class \(\mathfrak M\).

**Proof.** For each fixed \(j\), Hoeffding's inequality gives
\[
\Pr\{|\widehat\mu_{j,n}-\mu_j(M_0)|>r_{j,n}\}
\leq2e^{-2nr_{j,n}^2}=\alpha_n\omega_j.
\]
The countable union bound gives total noncoverage probability at most
\(\sum_j\alpha_n\omega_j=\alpha_n\). On the complementary event every defining inequality holds for \(M_0\); the empty-set fallback also contains it. \(\square\)

Every model with exactly the same observed-data law as \(M_0\) has the same expectation for all \(\phi_j\), so the outer interval formed from \(\widetilde{\mathcal C}_n^\infty\) covers the entire identified set. The price is that increasingly complex or rare test functions receive larger radii through small \(\omega_j\). This is not uniformity over every measurable test function.

For repeated looks and multiple lessons, choose weights \(\omega_{k,j}\) over the countable pair (lesson, test) with total sum one, and use
\[
r_{k,j,n}=
\sqrt{\frac{\log(2/(\alpha_n\omega_{k,j}))}{2n}},
\qquad
\alpha_n=\frac{\alpha}{n(n+1)}.
\]
A further union bound over looks gives overall error at most \(\alpha\), provided the countable lesson/test family is pre-indexed. This provides a precise countable-class alternative to finite tests.

### VC/pseudodimension boundary

For an uncountable test class, a uniform confidence region requires a uniform empirical-process bound, for example through VC-subgraph dimension, pseudo-dimension, covering numbers or Rademacher complexity. A finite collection of pointwise Hoeffding intervals does not automatically extend to such a class. The current Phase 04 theorem does not claim a numerical VC/pseudodimension radius. Any later VC-class implementation must supply a valid entropy/complexity bound under the actual measurable class and must account for data-dependent test selection. The literature audit records this boundary explicitly.
