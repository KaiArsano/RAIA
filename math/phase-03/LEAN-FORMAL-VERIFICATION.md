# Phase 03 — Lean 4 Machine-Verification Report

**Status:** The five mathematical results requested by the independent Phase 03 review are formalized in Lean 4 and pass the pinned CI build on the source head recorded below.  
**Lean toolchain:** `leanprover/lean4:v4.36.0`  
**Mathlib:** `v4.36.0`, pinned in the Lake configuration  
**Formal module:** [`RAIA.Phase03_Formal`](../phase-00/verification/lean/RAIA/Phase03_Formal.lean)  
**Root import:** [`RAIA.lean`](../phase-00/verification/lean/RAIA.lean)

The proofs are ordinary Lean theorem declarations. The new module contains no `sorry`, `admit`, or user-added axioms. The project uses Mathlib for measure theory and real analysis. Finite entropy and the finite information-theoretic identities are defined locally because the pinned Mathlib version does not provide the required Shannon-entropy API.

## 1. POMDP Bayesian filtering

**Lean declarations:** `FinitePOMDP`, `bayesNumerator`, `bayesEvidence`, `bayesFilter`, `bayesFilter_formula`.

The model is finite-alphabet: finite state, action, observation, and outcome types. It contains a transition kernel
\[
P(s'\mid s,a)
\]
and a **joint** observation/outcome likelihood
\[
W(o,y\mid s,s',a).
\]
Both kernels are nonnegative and normalized. The filter uses the prior belief and both likelihood factors:
\[
b_{t+1}(s')=
\frac{\sum_s b_t(s)P(s'\mid s,a_t)W(o_{t+1},y_{t+1}\mid s,s',a_t)}
{\sum_{\bar s}\sum_s b_t(s)P(\bar s\mid s,a_t)W(o_{t+1},y_{t+1}\mid s,\bar s,a_t)}.
\]
The update is defined when the predictive probability of the observed pair \((o_{t+1},y_{t+1})\) is positive. Lean proves the resulting masses are nonnegative, sum to one, and equal the displayed formula.

**Correction made:** this removes the independent review's finding that the written filter conditioned on the observation while omitting the separately recorded outcome. [The foundations now use the same joint likelihood.](FOUNDATIONS.md)

**Scope:** This proves the finite, known-model Bayesian filtering rule. It does not prove filtering for unknown model parameters or arbitrary continuous-state POMDPs.

## 2. Measure-theoretic total-variation utility inequality

**Lean declarations:** `bounded_utility_tvDist`, `bounded_utility_eventTotalVariation`, `eventTotalVariation_le_one`.

For an arbitrary measurable space, probability measures \(\mu,\nu\), measurable utility \(f\), and pointwise bounds \(m\le f\le M\), Lean proves
\[
\left|\int f\,d\mu-\int f\,d\nu\right|
\le \frac{M-m}{2}\,\operatorname{tvDist}_{\mathrm{Mathlib}}(\mu,\nu).
\]
The proof uses signed-measure subtraction, its total variation, and Mathlib's vector-measure integral norm inequality. Boundedness supplies integrability; centering the utility at \((m+M)/2\) supplies the half-range bound.

The module defines the probability-normalized distance as
\[
d_{\mathrm{TV}}(\mu,\nu):=\operatorname{tvDist}_{\mathrm{Mathlib}}(\mu,\nu)/2,
\]
and proves the equivalent bound
\[
|\mathbb E_\mu f-\mathbb E_\nu f|
\le (M-m)d_{\mathrm{TV}}(\mu,\nu).
\]
It also proves \(d_{\mathrm{TV}}\le 1\) for probability measures. The distinction matters because Mathlib's `tvDist` uses the full signed-measure variation normalization, whose maximum for probability measures is two.

## 3. Approximate-transformation composition

**Lean declarations:** `tvDist_iterate_bound`, `lineage_iterate_eq`, `approximate_transformation_composition`, `eventTV_iterate_bound`, `approximate_transformation_composition_eventTV`.

For a finite sequence of probability laws \(\mu_0,\ldots,\mu_n\), if each successive transformation satisfies
\[
d_{\mathrm{TV}}(\mu_{k+1},\mu_k)\le\varepsilon_k,
\]
Lean proves
\[
d_{\mathrm{TV}}(\mu_n,\mu_0)
\le\min\left\{1,\sum_{k=0}^{n-1}\varepsilon_k\right\}.
\]
Alongside it, if the registered lineage is unchanged at each step, Lean proves by induction that its final value equals its initial value. The combined theorem `approximate_transformation_composition_eventTV` proves both properties together.

The module also retains a general finite-sequence triangle-inequality result in Mathlib's full `tvDist` normalization. The capped-at-one result is explicitly restricted to probability measures, where that cap is valid.

## 4. Conditional rate-distortion identity

**Lean declarations:** `entropyMass`, `variableEntropy`, `conditionalEntropy`, `testChannelConditionalMI`, `markedTestChannelRate`, `conditionalRateDistortion`, `markedRateDistortion`, `conditional_rate_objective_decomposition`, `conditional_rate_distortion_identity`.

The pinned Mathlib version has no Shannon-entropy module covering this finite setup, so entropy is defined locally using Mathlib's `Real.negMulLog`. The proof uses finite joint distributions rather than assuming an entropy chain-rule axiom.

For finite alphabets, let the source summary be \((S,L)\), where \(L\) is the exact lineage field, and let the decoder output be \((L,\widehat S)\). A test channel is a joint distribution \(q(S,L,\widehat S)\) whose \((S,L)\)-marginal equals the prescribed source distribution. The feasible set additionally enforces the declared expected-distortion constraint. The marked rate is
\[
I((S,L);(L,\widehat S)),
\]
and the conditional predictive rate is
\[
I(S;\widehat S\mid L).
\]
For a nonempty feasible rate set bounded below, Lean proves the infimum identity
\[
R_{\mathrm{marked}}(D)
=H(L)+R_{S\mid L}(D).
\]
The exact lineage coordinate is present in every decoder message by construction.

**Scope:** This is the finite-alphabet conditional test-channel rate-distortion identity for the reduced predictive/lineage source pair. It is not a Shannon block-code theorem, a prefix-code theorem, nor a proof of operational achievability for arbitrary encoders over raw histories. The nonempty and bounded-below hypotheses make the real-valued infima well-defined.

## 5. Sequential information chain-rule identity

**Lean declaration:** `sequential_information_chain_rule`.

The proof defines finite Shannon entropy, conditional entropy, and the relevant conditional mutual-information functional explicitly. With \(S\) denoting the source history up to the current time, \(L\) the full cumulative lineage state at that time, \(\widehat S\) the current predictive reconstruction, and \(Z\) the previous decoder state, it proves
\[
I((S,L);(\widehat S,L)\mid Z)
=
H(L\mid Z)+I(S;\widehat S\mid L,Z).
\]
This is the finite-variable chain-rule decomposition. The lineage variable is the cumulative state, not only the newest lineage increment.

**Scope:** This is an information identity. It does not by itself establish a causal coding achievability theorem, an optimal encoder, or a universal operational rate.

## 6. Verification and reproducibility

The new module is imported by the central Lean root module, so the ordinary build checks it together with Phases 00–03. The Phase 03 workflow resolves the pinned Lake dependencies and builds with the Mathlib cache enabled. The repository-wide mathematical workflow uses the same dependency-resolution process.

The proof module is checked in CI; the exact-rational Python and SageMath suites remain separate regression fixtures. A successful build establishes the formal statements under their encoded definitions and assumptions; it does not establish novelty, production implementation, or real-world storage performance.

The independent review's false lineage/prediction separation argument is separately marked **refuted** in [the Consensus research record](CONSENSUS-RQ03-1-RESEARCH.md). The persistence snapshot now carries episode ID, record ID, and optional parent ID. The Python persistence fixture is explicitly an in-memory tuple reconstruction test, not a real serializer, storage engine, corruption test, or migration test.

## 7. Novelty status

These machine proofs improve verification strength; they do not change the novelty decision. The POMDP update, total-variation inequality, approximate composition, finite conditional rate identity, and sequential chain rule are established mathematical results under the stated assumptions. No novel theorem is claimed. The broader operational converse/achievability problem identified in RQ03-1 remains open.
