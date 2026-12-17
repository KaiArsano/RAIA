# Phase 04 — Independent Verification Record

**Independent audit verdict:** PASS for the declared Phase 04 mathematical scope and dedicated verification target.  
**Audited mathematical/code source head:** `e51a8023b6b62fc8667ce2e78d02be94b6785471`  
**Final PR head:** `11682b5a9acc2069d70f4f1e99e5672e7d46d4c7`  
**Pull request:** [#6 — merged 13 December 2026](https://github.com/KaiArsano/RAIA/pull/6)  
**Merge commit:** `0b5d9f9500946983e902f47bfc350df49bfcdbac`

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

## 4. Verification scope and acceptance boundary

The dedicated Phase 04 target is the scope of this report. Its successful build establishes that `RAIA.Phase04` compiles under the pinned Lean 4.36.0 / Mathlib v4.36.0 environment. It does not imply that the paper's unformalized general causal-inference arguments are machine-checked, nor does it make a claim about modules outside Phase 04. The Phase 04 Python and SageMath jobs check finite exact-rational fixtures, not general theorems.

## 5. Literature and novelty disposition

The review is targeted, not exhaustive. It covers the standard adjustment/potential-outcomes foundations, Hoeffding's inequality, counterfactual RL credit assignment, adaptive inference, and recent causal verification work.

The restricted confidence-controlled lesson theorem is correctly marked **not novel**: it combines design-unbiased inverse-probability weighting, Hoeffding concentration, and a Bonferroni/union-bound decision rule. The higher-level certificate/identification/LCB/provenance/abstention pattern also has close prior art in CIVeX. The joint problem involving uncertain graphs, partial identification, dependent provenance roots, adaptive lesson selection, and family-wise error control remains open.

## 6. Final acceptance boundary

**Phase 04 verdict: PASS within the declared mathematical and verification scope.**

This pass means the Phase 04 mathematical scope was independently re-derived, its finite fixtures passed, its declared Lean module compiled, and the novelty claim was conservatively screened. It does not mean that the Hoeffding/Bonferroni arguments are Lean-formalised, a causal graph inferred from real logs is correct, individual episode causes are generally identifiable, causal lessons have been implemented on a real AI system, or a novel theorem has been established.

PR #6 was merged on 13 December 2026. The final dedicated Phase 04 PR run [49068810275](https://github.com/KaiArsano/RAIA/actions/runs/49068810275) and push run [49068805138](https://github.com/KaiArsano/RAIA/actions/runs/49068805138) each passed the Phase 04 Python, SageMath, and Lean jobs on final PR head `11682b5a9acc2069d70f4f1e99e5672e7d46d4c7`.


## 7. Independent audit of the expanded Phase 04 package — 17 December 2026

**Verdict: CONDITIONAL PASS** for the expanded Phase 04 package under its stated model-class, sampling, test-family, calibration, and randomized-design assumptions. This addendum supplements the historical PR #6 audit above; it does not retroactively treat the older, narrower CI run as verification of the later extension source.

### 7.1 Source snapshot and change-control check

The expanded Phase 04 mathematical/code snapshot audited here is `435c83d6f66e9ccbc7bbf63de1858fecec1d667b`. Dedicated workflow run [49525336708](https://github.com/KaiArsano/RAIA/actions/runs/49525336708) is attached to that source snapshot and reports success. Its three relevant jobs were inspected individually:

- Python exact-rational causal checks — job `152475302780`: success.
- SageMath exact-rational causal checks — job `152475302487`: success.
- Lean 4 Phase 04 module — job `152475302926`: success, including the explicit `lake build RAIA.Phase04` step.

At the time of the initial audit addendum, the branch head was `209c6f327699b4306f65420cce00d023c2bd12c2`; that historical comparison is superseded by the final corrected-source verification in §7.5 below. Subsequent review found and corrected the calibration-margin presentation in both the Phase 04 derivation and Paper B, then reran the dedicated tests on the corrected source head.

### 7.2 Independent review of the statistical arguments

**Finite-alphabet model-set coverage.** For \(d\) observable symbols, the method-of-types bound
\[
\Pr\{D_{\mathrm{KL}}(\widehat p_n\Vert p_{M_0})>\epsilon\}
\leq(n+1)^d e^{-n\epsilon}
\]
with
\[
\epsilon=\frac{d\log(n+1)+\log(1/\alpha_n)}{n}
\]
has right-hand side exactly \(\alpha_n\). The empty-set fallback to the full declared model class cannot remove the true model. If the true SCM belongs to the declared class, the resulting model set has the stated coverage. On that event, every model with the exact same observational law has the same empirical KL divergence, so the outer estimand interval contains the entire observationally identified set. The interval endpoint operation is valid for a finite candidate class; arbitrary uncountable classes require the stated measurability/outer-probability regularity.

**Bounded-moment coverage on arbitrary measurable record spaces.** For each pre-registered measurable \(\phi_j:\mathcal Z\to[0,1]\), Hoeffding gives
\[
\Pr\{|\widehat\mu_{j,n}-\mu_j(M_0)|>r\}\leq2e^{-2nr^2}.
\]
At \(r=\sqrt{\log(2m/\alpha_n)/(2n)}\), the one-test failure probability is \(\alpha_n/m\); the union bound over \(m\) tests gives \(\alpha_n\). Observationally equivalent SCMs have exactly the same expectations for all fixed tests, so on the true-model coverage event they all belong to the moment confidence set. This is a partial-identification outer-set result, not a point-identification or unrestricted test-class guarantee.

**Countable tests, lessons, and repeated looks.** The allocation \(\alpha_{j,n}=\alpha/[j(j+1)n(n+1)]\) has total sum \(\alpha\), because each reciprocal-product series telescopes to one. The same argument applies to a countable pre-indexed (lesson, test) family with weights summing to one. This is valid without independence between tests or repeated looks, but the family and budget must be fixed before inspecting the corresponding validation outcomes. It does not cover arbitrary data-adaptive test construction or post-hoc unbudgeted lesson creation.

**Approximation and contamination margins.** The revised corollary separates (i) a target-law decomposition \(\varepsilon_{\rm obs}+\delta_{\rm model}\) from (ii) a direct total moment discrepancy \(\delta_{\rm total}\). In either case, Hoeffding's empirical radius plus the applicable deterministic moment discrepancy contains the representative model on the coverage event; the independently calibrated estimand discrepancy \(\kappa_{\rm model}\) then expands the outer interval to cover the target estimand. Each deterministic margin must be justified outside the concentration argument. The theorem cannot infer an unrestricted hidden-confounding bound from the same observational sample.

**Predictable randomized designs.** For the score
\[
W_i=\frac{A_iY_i}{p_i}-\frac{(1-A_i)Y_i}{1-p_i},
\]
conditional randomization yields \(\mathbb E[W_i\mid\mathcal F_{i-1}]=Y_i(1)-Y_i(0)\) for the running finite-population design when the unit and potential outcomes are predictable. The conditional score range width is \(1/[p_i(1-p_i)]\leq1/[\eta(1-\eta)]\). Conditional Hoeffding–Azuma followed by \(\alpha_n=\alpha/[n(n+1)]\) error spending gives the stated time-uniform interval for the running SATE. For the superpopulation theorem, fresh IID units and pre-treatment context imply \(\mathbb E[W_i\mid\mathcal F_{i-1}]=\tau_{\rm pop}\), so the martingale is centered at the fixed population ATE instead. These two estimands and their information assumptions are distinct; the package states this correctly.

**Decision soundness and non-identifiability.** The accept/reject/abstain rule is sound on a coverage event: if the interval contains the true estimand, a lower endpoint above the threshold cannot accept a null/below-threshold effect, and an upper endpoint below the threshold cannot reject an above-threshold effect. The Lean theorems encode this set-inclusion consequence. The Lean source does not construct the statistical confidence set or prove its coverage. The two-SCM example correctly exhibits equal observational laws and different intervention effects, so no estimator based solely on the unrestricted observational law can identify the effect over both models.

### 7.3 Independent finite calculations

Separate exact-rational calculations, independently re-written from the theorem definitions, confirmed:

- the confounding example has observational risk difference \(3/5\) while both intervention means equal \(1/2\);
- the method-of-types radius gives the advertised \((n+1)^d e^{-n\epsilon}=\alpha_n\) bound;
- the bounded-moment radius gives \(2e^{-2nr_n^2}=\alpha_n/m\);
- the finite and countable alpha-allocation identities;
- exhaustive predictable-propensity assignment enumeration gives \(\mathbb E[\widehat\tau_n]=\bar\tau_n\);
- exhaustive fresh-unit/context enumeration gives the HT mean equal to the fixed superpopulation ATE in the declared fixture;
- the calibrated moment-discrepancy margins satisfy the triangle inequality;
- the coverage-set decision contracts have the stated set-theoretic direction.

These calculations validate finite fixtures and constants only. They do not prove the general concentration inequalities.

### 7.4 Formal-verification boundary and open issues

The Lean verification has two distinct scopes. `RAIA.Phase04` proves the finite SCM non-identifiability construction, the HT algebraic expectation identity, posterior-odds invariance, covered-set positive/negative decision soundness, bounded-moment-region invariance under equal test signatures, and outer-interval inclusion conditional on coverage. The separate `RAIA.Phase04Superpopulation` module proves generic Hoeffding MGF lemmas (including a context-dependent conditional-kernel version), the fixed-context Bernoulli HT-residual mean-zero/range/sub-Gaussian results, a width-two unit-effect proxy, conditional-MGF composition without an independence premise, the corrected proxy identity, a finite-look two-sided sub-Gaussian martingale bound, mean-radius inversion, a countable union bound, and the exact telescoping alpha-spending sequence. The latter results assume the adaptedness, measurability, filtration, initial-MGF and conditional-MGF hypotheses encoded in their Lean types. They do not prove one end-to-end bridge deriving every sequential premise from the full fresh-IID/context-adaptive causal sampling design. Method-of-types coverage, the g-formula/adjustment theorem, calibration, and the sampling-model bridge remain paper-level.

The broader unified result remains **restricted/open**: graph correctness or misspecification, uncalibrated hidden confounding, arbitrary data-adaptive test/lesson selection, shared/dependent provenance roots, unknown propensities, interference, and uncountable test classes without an appropriate complexity bound are not solved. Individual episode counterfactuals and production RAIA runtime validation are also outside this phase.

The legacy aggregate Phase 00–03 Lean regression was not run; it is not counted as a pass. Only the isolated Phase 04 target is included in this verdict. No novelty or priority claim is made.


### 7.5 Historical corrected-source verification — earlier snapshot (superseded by §7.6)

The earlier corrected mathematical and TeX source snapshot was `fb0f735035b731c64c2efbaa03540b3157ebe202`. This section is retained as historical evidence; its superpopulation ATE proof is superseded by §7.6.

Dedicated Phase 04 workflow [49996104621](https://github.com/KaiArsano/RAIA/actions/runs/49996104621) completed with conclusion **success** on that exact head. Its three jobs were inspected individually:

- Python exact-rational causal checks — job `154111043073`: success.
- SageMath exact-rational checks — job `154111042964`: success.
- Lean 4 formal checks — job `154111042603`: success. The pinned toolchain and Mathlib dependency/cache steps completed, and the explicit `Build Phase 04 Lean module explicitly` step passed.

Paper B was rebuilt from the corrected TeX source in workflow [49996104652](https://github.com/KaiArsano/RAIA/actions/runs/49996104652). Its `compile-and-commit` job `154111542365` completed successfully, including both `Compile Paper B in the Papers directory` and `Verify and commit the generated PDF`.

At the time of this historical record, PR #11 branch head was `19d517b20be15e88ce5e9b62d2ddabe7588398fa`. A Git comparison from the tested source head `fb0f735035b731c64c2efbaa03540b3157ebe202` to this final head reports only the generated `math/Papers/Paper-B.pdf` and Phase 04 verification/status documentation (`README.md`, `INDEPENDENT-VERIFICATION.md`, `EXECUTION-LOG.md`, `PHASE-04-STATUS.md`, and `RESULT-REGISTER.md`). The corrected Phase 04 derivation, Paper B TeX source, Lean module, and Python/Sage fixtures are unchanged from the successful Phase 04 CI source. The generated PDF is the artifact committed by the successful Paper B build.

The current extension branch remains in PR [#11](https://github.com/KaiArsano/RAIA/pull/11), which is open and unmerged. The PR also carries Phase 05–06 work, so this Phase 04 audit does not merge it.

For completeness, the aggregate Phase 00–03 Lean jobs remained skipped (manual opt-in) in the aggregate workflow runs [49996104750](https://github.com/KaiArsano/RAIA/actions/runs/49996104750) and [49996104654](https://github.com/KaiArsano/RAIA/actions/runs/49996104654). They were not run and are not counted as passes. The Phase 04 verdict relies only on the isolated Phase 04 target.

**Final independent verdict: CONDITIONAL PASS** for Phase 04 under the declared SCM-class, IID sampling, pre-registered finite/countable test-family, calibration, and randomized-design assumptions. The statistical coverage theorems remain paper proofs, not fully Lean-formalized results. The open issues listed in §7.4 remain open.


### 7.6 Corrected superpopulation ATE proof and final verification — 17 December 2026

The superpopulation ATE proof was corrected after the audit found that
\(c_\eta=1/[\eta(1-\eta)]\) bounded the conditional range of the
randomization residual \(W_i-\tau_i\), but not in general the past-conditional
range of \(W_i-\tau_{\rm pop}\). The corrected proof writes
\[
W_i-\tau_{\rm pop}
=(W_i-\tau_i)+(\tau_i-\tau_{\rm pop}),
\]
uses conditional Hoeffding-lemma bounds with widths \(c_\eta\) and \(2\),
and combines them through the tower property without assuming independence.
The corrected radius uses
\[
s_\eta=\sqrt{c_\eta^2+4},\qquad
r_n=s_\eta\sqrt{\frac{\log(2/\alpha_n)}{2n}},
\quad \alpha_n=\frac{\alpha}{n(n+1)}.
\]
A heterogeneous-effects exact counterexample with \(\eta=1/4\) has score
support \(\{-4,0,4\}\), width \(8>c_\eta=16/3\); it demonstrates the old
proof-step gap but does not by itself disprove the former coverage claim.

The corrected source snapshot was
5d4c483c51d9f39fd8256e5bcd15cd29fca9a081. Dedicated Phase 04 workflow
[50009650028](https://github.com/KaiArsano/RAIA/actions/runs/50009650028)
completed successfully, with:
- Python exact-rational checks, job 154155762702: success.
- SageMath exact-rational checks, job 154155762958: success.
- Isolated Lean 4 build, job 154155762415: success, including the
  explicit lake build RAIA.Phase04 step.

Paper B build [50009650019](https://github.com/KaiArsano/RAIA/actions/runs/50009650019),
job 154155740689, passed compilation, PDF validation, and commit. The
current PR #11 tip is b59ff862b300919aad479ac66c986bfdb1481f24, a
PDF-only commit whose parent is the tested source snapshot. Thus the
mathematical source, Paper B TeX, Lean module and test fixtures match the
verified source.

The legacy Phase 00–03 Lean regression remained skipped (manual opt-in),
job 154155745014 in aggregate run
[50009650196](https://github.com/KaiArsano/RAIA/actions/runs/50009650196).
It is not counted as a pass. **Final independent verdict: CONDITIONAL PASS**
for Phase 04 under the assumptions recorded in this package. The general
probability-concentration proof remains paper-level; the Lean module verifies
only the declarations enumerated in LEAN-FORMAL-VERIFICATION.md.


### 7.7 Lean formalization extension and final current-source verification — 17 December 2026

The separate module `RAIA.Phase04Superpopulation` now machine-checks the generic concentration chain used by corrected P04-14. Its declarations derive the centered Bernoulli HT assignment residual proxy from its fixed-context support interval, establish the width-two centered unit-effect proxy, combine these components by conditional MGF/tower-property composition without assuming independence, and identify the total proxy as
\[
1+(c_\eta/2)^2=(c_\eta^2+4)/4.
\]
The module also proves the two-sided finite-look filtration tail bound, derives the empirical-mean radius by algebraic inversion, applies a countable union bound, proves that the weights `1/((n+1)(n+2))` sum to one, scales them by `alpha`, and instantiates the anytime confidence sequence with the exact spending rule `alpha/((n+1)(n+2))` at look `n+1`.

The scope is conditional and compositional. The filtration theorem assumes strong adaptedness, an initial sub-Gaussian MGF bound, and the per-step conditional MGF bound. The supplement includes fixed-context and kernel-level Hoeffding/composition lemmas, but does not establish a single end-to-end construction of the actual causal sampling model, filtration and every conditional MGF premise from raw assumptions. The broader boundaries in §7.4 therefore remain.

Dedicated Phase 04 workflow [50086638733](https://github.com/KaiArsano/RAIA/actions/runs/50086638733) completed successfully on code commit `bd42a498a0d34f795538ef4c0b9d054039c707db`. The exact jobs were:
- Python exact-rational checks, `154421400854`: **success**.
- SageMath exact-rational checks, `154421401539`: **success**.
- Lean 4 formal checks, `154421401728`: **success**, including explicit builds of both `RAIA.Phase04` and `RAIA.Phase04Superpopulation`.

Paper B compilation, PDF verification and generated-artifact commit passed in [run 50086638940](https://github.com/KaiArsano/RAIA/actions/runs/50086638940), job `154421404975`. The PDF-only commit `b70a6c71cc54d5fdbd6c39bf75811dcd7a19eaa7` is the PR #11 tip after the tested source commit; comparison confirms that only `math/Papers/Paper-B.pdf` changed after the tested Lean/Python/Sage source snapshot. PR #11 remains open and unmerged because it also carries Phases 05–06.

The legacy Phase 00–03 Lean regression was not run and is not counted as passing. **Current independent verdict: CONDITIONAL PASS** for the Phase 04 mathematical package under its stated SCM-class, fresh-IID sampling, pre-registered test-family, calibration, and randomized-design assumptions. No unrestricted causal-identification or deployed-system assurance claim is made.
