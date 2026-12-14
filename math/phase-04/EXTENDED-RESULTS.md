# Phase 04 — Extended Results: Partial Identification and Anytime-Valid Causal Validation

**Scope:** These are additional paper-level results for finite observational alphabets and predictable randomized assignment. They do not claim identification under arbitrary latent confounding, graph misspecification, interference, or nonstationary observational sampling.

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
