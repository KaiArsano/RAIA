# Phase 04 — Targeted Literature Review

**Review date:** 2026-12-11  
**Purpose:** Establish the prior-art boundary for causal attribution, counterfactual responsibility, and confidence-controlled experience validation.  
**Disposition:** The required mathematical ingredients are established; the current restricted theorem is not claimed as novel.

## 1. Causal identification and adjustment

Pearl's causal-diagram framework gives graphical conditions for identifying causal effects from nonexperimental data. The back-door criterion relates valid adjustment sets to blocking paths that enter the treatment variable; under the relevant model and positivity assumptions it yields an adjustment formula. This directly overlaps the Phase 04 distinction between observational association and interventional effect.

- Pearl, “Causal Diagrams for Empirical Research,” *Biometrika* 82(4), 1995. https://doi.org/10.1093/biomet/82.4.669
- Pearl, “An Introduction to Causal Inference,” *The International Journal of Biostatistics* 6(2), 2010. https://doi.org/10.2202/1557-4679.1203
- van der Zander, Liśkiewicz, and Textor, “Separators and Adjustment Sets in Causal Graphs: Complete Criteria and an Algorithmic Framework,” 2019. https://arxiv.org/abs/1803.00116

The Phase 04 adjustment theorem is the standard g-formula under consistency, conditional exchangeability, and positivity. No novelty is claimed.

## 2. Potential outcomes, experiments, and finite-sample inference

The potential-outcomes framework distinguishes the realised outcome from the counterfactual outcome under an alternative treatment. Randomisation makes the assignment mechanism known and supports design-based estimation. The Horvitz–Thompson identity is a direct consequence of inverse-probability weighting, and the one-sided finite-sample bound in the foundations uses Hoeffding's inequality for independent bounded variables.

- Hoeffding, “Probability Inequalities for Sums of Bounded Random Variables,” *JASA* 58(301), 1963. https://doi.org/10.1080/01621459.1963.10500830
- Hernán and Robins, *Causal Inference: What If*, 2020. https://www.hsph.harvard.edu/miguel-hernan/causal-inference-book/
- Li, Spertus, and Stark, “Exact and Conservative Inference for the Average Treatment Effect in Stratified Experiments with Binary Outcomes,” 2025. https://arxiv.org/abs/2508.03834

The finite-population confidence theorem is deliberately narrow. It does not replace the much broader literature on design-based, stratified, adaptive, or observational inference.

## 3. Counterfactual credit assignment

Mesnard et al. explicitly study counterfactual credit assignment in model-free reinforcement learning. They frame the goal as separating skill from luck, and develop future-conditional value baselines/critics with conditions for unbiasedness and lower variance. This is directly relevant to the Phase 04 requirement to avoid crediting an action with an outcome caused by exogenous factors or later events.

- Mesnard et al., “Counterfactual Credit Assignment in Model-Free Reinforcement Learning,” *ICML 2021*, PMLR 139, 7654–7664. https://proceedings.mlr.press/v139/mesnard21a.html

Therefore a general claim that RAIA is the first to formalise action-versus-luck attribution would be untenable. The Phase 04 foundation distinguishes this sequential credit-assignment problem from ATE identification instead of treating them as interchangeable.

## 4. Confidence-controlled causal action verification

Rovai's 2026 preprint CIVeX is especially close to the candidate confidence-controlled acceptance idea. It proposes causal certificates carrying a committed graph, assumptions, an identification argument, an estimate, a one-sided lower confidence bound, provenance, and risk limits. It has four verdicts, including experiment and abstain, and states false-execution results conditional on graph correctness and confidence-bound validity.

- Rovai, “CIVeX: Causal Intervention Verification for Language Agents,” arXiv:2605.09168, 2026. https://arxiv.org/abs/2605.09168

CIVeX concerns a runtime gate for a proposed state-changing action, whereas Phase 04 concerns whether a logged episode can become a persistent causal lesson. This difference in object and lifecycle is meaningful as scope, but merely changing the application from action gating to memory acceptance is not enough to establish a novel theorem. The certificate/LCB/provenance/abstention combination is already explicit prior art.

## 5. Causal graph correctness is a separate trusted assumption

Rovai's later red-team preprint modifies the committed causal graph while retaining the certificate-generation procedure. It reports that a missing latent-confounding edge can make the certificates internally valid but causally wrong. This makes graph correctness an assumption that needs its own evidence and cannot be folded into an estimator's confidence interval.

- Rovai, “Who Verifies the Graph? Misspecification Attacks on Causal Action Verification for Language Agents,” arXiv:2609.40027, 2026. https://arxiv.org/abs/2609.40027

The Phase 04 rule is consequently explicit: statistical uncertainty conditional on a graph is not a probability bound on graph misspecification.

## 6. Sequential inference

Adaptive and repeatedly inspected causal analyses have their own confidence-sequence literature. For example, Cook, Mishler, and Ramdas derive semiparametric efficient inference and sequential confidence sequences for adaptive experiments. This precludes treating a fixed-sample Hoeffding interval as automatically valid after data-dependent stopping or repeated unadjusted checking.

- Cook, Mishler, and Ramdas, “Semiparametric Efficient Inference in Adaptive Experiments,” *PMLR* 236, 2024. https://proceedings.mlr.press/v236/cook24a.html
- Waudby-Smith et al., “Time-uniform central limit theory and asymptotic confidence sequences,” 2021. https://arxiv.org/abs/2103.06476

This paragraph describes the original fixed-analysis Phase 04 result. The later Phase 04 extension adds separate anytime-valid statements for the running finite-population SATE and the fixed superpopulation ATE. The latter requires fresh IID units, pre-treatment context, and known predictable context-adaptive propensities; its proof combines a bounded randomization residual with the IID unit-effect fluctuation through conditional moment-generating functions. Neither result makes an ordinary fixed-time interval valid under repeated inspection without its stated error allocation.

## 7. Novelty conclusion

The roadmap's candidate theorem—confidence-controlled acceptance of causal lessons—is achieved here only in a restricted randomized finite-population setting. Its proof is assembled from:

1. the design-unbiased Horvitz–Thompson score;
2. Hoeffding's one-sided concentration inequality;
3. the union bound for a pre-specified finite family.

The ingredients and this style of confidence-controlled decision are established. CIVeX directly overlaps the higher-level certificate/threshold/provenance/abstention concept. Therefore **N04-01 is not claimed as novel**.

A possible future research question is a single theorem that jointly accounts for (i) partial identification under a set of plausible causal graphs, (ii) dependence induced by shared or duplicated provenance roots, (iii) adaptive lesson selection and query drift, and (iv) family-wise false-acceptance control. This is an open question only; no theorem or novelty claim is made for it.

## 8. Coverage limitations

This is a targeted review, not an exhaustive review of all causal-inference, Bayesian, counterfactual, credit-assignment, and sequential-testing literature. Publication status and versions should be rechecked before a later publication submission.


## 2026-12-14 — Sequential and finite-model inference extension

- Howard, Ramdas, McAuliffe, and Sekhon (2021), “Time-uniform, nonparametric, nonasymptotic confidence sequences,” *Annals of Statistics* 49(2), 1055–1080. DOI: https://doi.org/10.1214/20-AOS1991. This provides standard martingale confidence-sequence machinery; RAIA's predictable HT score and running finite-population target require their own conditional range and filtration derivation.
- Cook, Mishler, and Ramdas (2024), “Semiparametric Efficient Inference in Adaptive Experiments,” PMLR 236. DOI: https://doi.org/10.48550/arXiv.2311.18274. Adaptive experiment inference reinforces that fixed-time bounds cannot simply be reused under data-dependent stopping.
- Cover and Thomas (2006), *Elements of Information Theory*, 2nd ed. The finite-alphabet method-of-types inequality is standard; the finite candidate-SCM set and partial-identification outer interval are the declared RAIA specialization.

The confidence-set coverage proof remains limited to IID finite-alphabet observations from a true SCM contained in the declared class. The randomized confidence sequence uses known predictable propensities bounded away from zero and one, bounded potential outcomes, consistency, and no interference. No claim is made about coverage for misspecified graphs or arbitrary observational logs.


## 2026-12-14 — Continuous observations, partial identification, and adaptive trials

- **Canay and Shaikh (2016),** *Practical and Theoretical Advances in Inference for Partially Identified Models*, CEMMAP Working Paper CWP05/16. DOI: https://doi.org/10.1920/wp.cem.2016.0516. This review emphasizes uniformly valid confidence regions for identified sets characterized by finite moment inequalities. It supports the distinction between point identification and set identification; it does not imply that a finite number of moments identifies an unrestricted SCM.
- **Frauen, Melnychuk, and Feuerriegel (2023),** “Sharp Bounds for Generalized Causal Sensitivity Analysis,” NeurIPS 36. DOI: https://doi.org/10.52202/075280-1765. This work derives sharp bounds under explicit relaxations of unconfoundedness and covers discrete, continuous, and time-varying treatments. It demonstrates that hidden-confounding analysis requires a sensitivity model, not merely a confidence interval around an observational estimate.
- **Dorn, Guo, and Kallus (2025),** “Doubly-Valid/Doubly-Sharp Sensitivity Analysis for Causal Inference with Unmeasured Confounding,” JASA 120(549), 331–342. DOI: https://doi.org/10.1080/01621459.2024.2335588. This is relevant prior art for sharp and doubly robust sensitivity analysis with unmeasured confounding.
- **McClean, Branson, and Kennedy (2026),** “Calibrated Sensitivity Models,” *Biometrika* 113(2), asag001. DOI: https://doi.org/10.1093/biomet/asag001. This work explicitly studies calibration of sensitivity parameters and uncertainty in measured-confounding benchmarks. It supports the present requirement that approximation/sensitivity margins be calibrated rather than simply declared.
- **Melnychuk, Frauen, and Feuerriegel (2023),** “Partial Counterfactual Identification of Continuous Outcomes with a Curvature Sensitivity Model,” NeurIPS 36. DOI: https://doi.org/10.52202/075280-1390. This gives continuous-outcome partial-identification results under a specified sensitivity model.
- **Hoeffding (1963),** “Probability Inequalities for Sums of Bounded Random Variables,” JASA 58(301), 13–30. DOI: https://doi.org/10.1080/01621459.1963.10500830. The new bounded-moment region is a finite-test Hoeffding/union-bound construction for arbitrary measurable records; it is not a new empirical-process theorem.
- **Howard et al. (2021),** “Time-uniform, nonparametric, nonasymptotic confidence sequences,” *Annals of Statistics* 49(2), 1055–1080. DOI: https://doi.org/10.1214/20-AOS1991. This supports summable-error and martingale confidence-sequence reasoning. The RAIA SATE and superpopulation ATE statements separately derive their own target and filtration assumptions.
- **Cook, Mishler, and Ramdas (2024),** “Semiparametric Efficient Inference in Adaptive Experiments,” PMLR 236. https://proceedings.mlr.press/v236/cook24a.html. This reinforces that adaptive randomized designs require an explicit conditional sampling model.

**Phase 04 novelty disposition:** the moment confidence set is a direct nonasymptotic specialization for a finite pre-registered test family; the contamination/misspecification result is a triangle-inequality outer-coverage corollary under calibrated margins; and the superpopulation ATE sequence is a bounded martingale Hoeffding–Azuma specialization. No novelty or priority claim is made. The unrestricted problem remains unidentifiable without assumptions, and a finite feature signature is not a uniform confidence region over all measurable tests.
