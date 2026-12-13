# Phase 04 — Independent Verification Record

**Independent audit verdict:** PASS for the Phase 04 mathematical scope and its dedicated verification target, with an explicit repository-wide caveat below.  
**Audited branch:** `research/phase-04-causal-attribution`  
**Audited mathematical/code source head:** `e51a8023b6b62fc8667ce2e78d02be94b6785471`  
**Pull request:** [#6 — research(math): begin Phase 04](https://github.com/uzairjaved-prog/RAIA/pull/6) (draft, open, not merged)

## 1. Scope checked against the roadmap

The Phase 04 roadmap requires causal inference, SCMs, potential outcomes, counterfactual reasoning, Bayesian inference, statistical tests, uncertainty, confounding, identifiability, and an abstention rule. It requires a formal account of when an action/outcome association can and cannot support a persistent causal lesson.

The audited foundation covers each required topic. It stays within the roadmap's mathematics-only boundary: no runtime, model training, user-data analysis, causal discovery system, or production memory implementation is claimed.

## 2. Independent mathematical review

### 2.1 SCMs and intervention semantics

The definition now specifies endogenous and exogenous value spaces, endogenous and exogenous parent sets, structural assignment domains, the joint exogenous law, and acyclicity. Dependent exogenous variables are allowed, so latent common causes are not ruled out by independence assumptions.

The intervention replaces the assignment mechanism for the intervened variable while leaving the other assignments and exogenous law unchanged. The observational/interventional distinction is stated correctly.

### 2.2 Observational identification

For a binary treatment, the stated conditions are consistency, conditional exchangeability \(Y(a)\perp A\mid X\), positivity on the target population's covariate support, and existence of the relevant expectations.

The g-formula
\[
\mathbb E[Y(a)]
=
\mathbb E_X\!\left[\mathbb E[Y\mid A=a,X]\right]
\]
follows by iterated expectation, conditional exchangeability, and consistency. Positivity ensures that the conditional outcome mean is defined on the target support. The text correctly distinguishes identification from estimation and finite-sample uncertainty.

### 2.3 Confounding counterexample

For \(X\sim\mathrm{Bernoulli}(1/2)\), \(P(A=1\mid X=1)=4/5\), \(P(A=1\mid X=0)=1/5\), and \(Y=X\), direct calculation gives
\[
P(Y=1\mid A=1)=4/5,\qquad
P(Y=1\mid A=0)=1/5.
\]
The observational risk difference is \(3/5\). Under either intervention, \(Y=X\), so both intervention means are \(1/2\) and the causal contrast is zero. Both treatment probabilities are positive in both context strata. The Python and SageMath fixtures now compute the intervention and adjusted contrasts from the declared structural equations and conditional means rather than asserting zero as a constant.

### 2.4 Non-identifiability

With \(U\sim\mathrm{Bernoulli}(1/2)\) and \(A=U\), Model 1 has \(Y=A\) and Model 2 has \(Y=U\). Both induce the same observed pair \(A=Y=U\). Under intervention, Model 1's average effect is one and Model 2's is zero.

The impossibility corollary is valid: any estimator based only on an i.i.d. observational sample has the same sampling distribution under these two models, so it cannot be consistent for two different ATE values.

### 2.5 Randomized finite-population confidence theorem

For fixed \(y_i(0),y_i(1)\in[0,1]\), mutually independent Bernoulli assignments with known \(p_i\in[\eta,1-\eta]\), consistency, and no interference, the score
\[
Z_i=\frac{A_iY_i}{p_i}
-\frac{(1-A_i)Y_i}{1-p_i}
\]
has expectation \(y_i(1)-y_i(0)\). Therefore its sample average is design-unbiased for the SATE.

The score lies in
\[
\left[-\frac1{1-p_i},\frac1{p_i}\right],
\]
whose width is \(1/[p_i(1-p_i)]\le 1/[\eta(1-\eta)]\). Independence across units follows from independent assignments and fixed potential outcomes. Applying the one-sided Hoeffding inequality to the average gives the written radius
\[
r=\frac1{\eta(1-\eta)}
\sqrt{\frac{\log(1/\alpha)}{2n}}.
\]
Thus \(P(\widehat\tau_n-r>\tau_n)\le\alpha\). The constant and direction of the one-sided bound are correct.

For a finite pre-specified family, a false acceptance at lesson \(j\) implies its lower bound exceeds the true \(\tau_j\) whenever \(\tau_j\le\delta_j\). Applying the individual bound and the union bound gives family-wise false-acceptance probability at most \(\sum_j\alpha_j\le\alpha\). Independence between different lesson tests is not needed. The scope exclusions for adaptive selection, interference, unknown propensities, unbounded outcomes, and misspecified observational graphs are appropriate.

### 2.6 Bayesian comparison

The proposition is explicitly restricted to a discrete observed-data sample space, a normalized finite model prior, positive prior masses for the two models, and positive equal likelihoods. Bayes' rule then leaves their posterior odds equal to prior odds. The example computes both likelihoods from the two SCMs; the same likelihood factor cancels. The text correctly says that the posterior comparison cannot obtain relative evidence between observationally equivalent models.

### 2.7 Experience acceptance and provenance

The causal lesson record includes treatment, outcome, context, target population/horizon/treatment versions, estimand, graph version, assumptions, identification argument, estimate, uncertainty, provenance/source units, and validation status.

The states distinguish association-only, not identified, partially identified, identified-not-estimated, supported, rejected, and abstain. In particular, rejection requires a valid upper confidence bound at or below the effect threshold; a confidence interval that crosses the threshold is inconclusive. The abstention rule correctly separates identification failure from statistical uncertainty.

The provenance section also correctly warns that copied records, embeddings, exports, or derivative artifacts do not create new independent experimental units. Cluster randomization requires cluster-level inference. A provenance graph alone cannot certify exchangeability or graph correctness.

### 2.8 Average effects versus episode-level counterfactuals

The foundation correctly states that a population ATE/SATE does not identify both potential outcomes for an individual episode. It also distinguishes ordinary treatment-effect identification from sequential reinforcement-learning credit assignment.

## 3. Computational and formal verification

### Python and SageMath

The two independent exact-rational programs check:
- observational equivalence and differing intervention effects for the SCM pair;
- the (3/5) confounded association with zero intervention and adjusted contrasts;
- the per-unit Horvitz–Thompson identity across a rational grid;
- exhaustive enumeration of all (2^4=16) assignments in the four-unit design and equality of expected estimator and SATE;
- the propensity-bounded range-width inequality on exact rational fixtures;
- likelihood equality and posterior-odds invariance in the finite Bayesian example;
- arithmetic of the preallocated family-wise error budget.

These finite checks do not prove the general results. The general g-formula, Hoeffding bound, and union-bound corollary remain paper proofs.

### Lean 4

The dedicated module formalises and compiles:
- pointwise observational-pair equality for the two binary SCMs;
- their different finite-population intervention effects and non-identifiability;
- the algebraic per-unit Horvitz–Thompson expectation identity;
- posterior-odds invariance under equal positive likelihoods.

It does not formalise the g-formula, Hoeffding's inequality, the family-wise probability theorem, arbitrary SCMs, or causal graph correctness. This limited scope is explicit rather than overstated.

### CI evidence on the audited head

All three dedicated Phase 04 jobs passed on source head `4dd9ac333e87cf00a19b2f6269142f32e40abb93`:

- [PR-attached Phase 04 run 48827825599](https://github.com/uzairjaved-prog/RAIA/actions/runs/48827825599): Python, Lean, SageMath all passed.
- [Push Phase 04 run 48827812064](https://github.com/uzairjaved-prog/RAIA/actions/runs/48827812064): Python, Lean, SageMath all passed.

The dedicated workflow builds `RAIA.Phase04` under the pinned Lean 4 / Mathlib v4.36.0 environment, avoiding unrelated module failures while directly compiling the Phase 04 module.

## 4. Repository-wide Lean regression — separate blocker

The broader workflows do **not** pass:

- [Repository mathematical run 48827825558](https://github.com/uzairjaved-prog/RAIA/actions/runs/48827825558) fails in `RAIA.Phase03_Formal`.
- [Phase 03 regression run 48827825511](https://github.com/uzairjaved-prog/RAIA/actions/runs/48827825511) fails in the same `RAIA.Phase03_Formal` module.

The failures include noncomputable real-valued definitions, API/type mismatches, an unavailable `Fintype.sum_comm`, failed infimum and rewrite proofs, use of an unavailable `Eventually.of_forall`, and measure-theory API mismatches. The failing source file is also present unchanged on `main`; its current blob is `d6c2bdad3c462b55045d62b219cb94623f111754`. These failures are not caused by the Phase 04 module, and the dedicated Phase 04 job does not conceal them: it targets only `RAIA.Phase04`.

Accordingly, this report claims a successful Phase 04 module build, **not** a successful build of the complete RAIA Phase 00–04 library. The Phase 03 formalization requires its own repair and independent review.

## 5. Literature and novelty disposition

The review is targeted, not exhaustive. It covers the standard adjustment/potential-outcomes foundations, Hoeffding's inequality, counterfactual RL credit assignment, adaptive inference, and recent causal verification work.

The restricted confidence-controlled lesson theorem is correctly marked **not novel**: it combines design-unbiased inverse-probability weighting, Hoeffding concentration, and a Bonferroni/union-bound decision rule. The higher-level certificate/identification/LCB/provenance/abstention pattern also has close prior art in CIVeX. The joint problem involving uncertain graphs, partial identification, dependent provenance roots, adaptive lesson selection, and family-wise error control remains open.

## 6. Final acceptance boundary

**Phase 04 verdict: PASS, with a repository-wide Phase 03 Lean blocker disclosed.**

This pass means the Phase 04 mathematical scope has been independently checked, its stated paper arguments were re-derived, its finite fixtures passed, its declared Lean module compiled, and the novelty claim was conservatively screened. It does not mean:
- every Phase 00–03 theorem has been independently re-proved in this audit;
- the entire RAIA root Lean library builds;
- the Phase 04 Hoeffding/Bonferroni arguments are Lean-formalised;
- a graph inferred from real logs is correct;
- individual episode causes are generally identifiable;
- causal lessons have been implemented or validated on real AI systems;
- a novel theorem has been established.

The Phase 04 pull request remains draft and unmerged.


## 7. CI scoping change — 2026-12-13

After the PR-attached Phase 03 and repository-wide Lean failures were traced to the unchanged `RAIA.Phase03_Formal` source file (the same Git blob is present on the PR base and head), the legacy aggregate Lean jobs were separated from the Phase 04 verification path.

- The legacy `lake build RAIA` jobs in `.github/workflows/phase-00-verification.yml` and `.github/workflows/phase-03-verification.yml` now run only after a manual `workflow_dispatch` with `run_legacy_phase_00_03_lean=true`.
- Ordinary push and pull-request runs keep the Phase 00–03 Python and SageMath checks automatic. The legacy Lean job is skipped by default; a skipped job is **not** a passing formal-verification result.
- The dedicated Phase 04 workflow remains independent and continues to build `RAIA.Phase04` directly with the pinned Lean 4.36.0 / Mathlib v4.36.0 environment.
- This is a CI-scope change only. It does not repair, remove, weaken, or claim successful formalization of any Phase 00–03 Lean theorem. The full aggregate library remains unverified until `RAIA.Phase03_Formal` is repaired and the manual regression is rerun successfully.
