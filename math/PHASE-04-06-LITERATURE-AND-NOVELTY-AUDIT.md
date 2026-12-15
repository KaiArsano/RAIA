# RAIA Phases 04–06 — Literature Map and Novelty-Risk Audit

**Review date:** 14 December 2026  
**Scope:** the exact required results in `docs/Plan/Math-Plan.md` for Phases 04, 05 and 06.  
**Disposition:** the conditional mathematical packages are complete under the assumptions recorded in the phase foundations and Paper B. No theorem-level novelty or priority claim is made.

This review separates (i) established prior results, (ii) the RAIA specialization proved here, and (iii) generalizations that remain unsupported. A theorem is not considered novel because it is written in RAIA notation or because a standard result is applied to a new registry abstraction.

---

## 1. Phase 04 — Causal attribution and experience validation

### 1.1 Literature map

| Topic | Established literature and exact source | What it supports | Consequence for the RAIA result |
|---|---|---|---|
| Structural causal models, intervention and adjustment | Pearl, J. (1995), “Causal Diagrams for Empirical Research,” *Biometrika* 82(4), 669–688. DOI: [10.1093/biomet/82.4.669](https://doi.org/10.1093/biomet/82.4.669). Pearl, J. (2010), “An Introduction to Causal Inference,” *The International Journal of Biostatistics* 6(2). DOI: [10.2202/1557-4679.1203](https://doi.org/10.2202/1557-4679.1203). Hernán, M. A. and Robins, J. M. (2020), *Causal Inference: What If*. [Book and chapters](https://www.hsph.harvard.edu/miguel-hernan/causal-inference-book/). | SCM semantics, interventions, graphical adjustment, exchangeability, positivity, consistency, and causal non-identifiability. | The Phase 04 definitions and adjustment identity are standard. The explicit pair of observationally equivalent SCMs with different intervention effects is a concrete impossibility fixture, not a general new identification theorem. |
| Partial identification and confidence regions | Canay, I. A. and Shaikh, A. M. (2016), *Practical and Theoretical Advances in Inference for Partially Identified Models*, CEMMAP Working Paper CWP05/16. DOI: [10.1920/wp.cem.2016.0516](https://doi.org/10.1920/wp.cem.2016.0516). [Publisher record](https://cemmap.ac.uk/publication/practical-and-theoretical-advances-in-inference-for-partially-identified-models/). | Identified sets, moment-inequality characterizations, and the requirement for uniformly valid confidence regions over relevant distribution classes. | The RAIA bounded-moment region is a simple finite-test nonasymptotic Hoeffding construction. It is not a general uniformly valid moment-inequality procedure for data-adaptive or unrestricted function classes. |
| Sensitivity analysis for hidden confounding | Frauen, D., Melnychuk, V. and Feuerriegel, S. (2023), “Sharp Bounds for Generalized Causal Sensitivity Analysis,” NeurIPS 36. DOI: [10.52202/075280-1765](https://doi.org/10.52202/075280-1765). Dorn, J., Guo, K. and Kallus, N. (2025), “Doubly-Valid/Doubly-Sharp Sensitivity Analysis for Causal Inference with Unmeasured Confounding,” *Journal of the American Statistical Association* 120(549), 331–342. DOI: [10.1080/01621459.2024.2335588](https://doi.org/10.1080/01621459.2024.2335588). | Sharp or doubly valid bounds under explicit sensitivity models for unmeasured confounding. | The RAIA approximate-model corollary is only a wrapper around externally calibrated moment and estimand discrepancy margins. It does not identify or calibrate the sensitivity parameter. |
| Calibration of sensitivity parameters | McClean, A., Branson, Z. and Kennedy, E. H. (2026), “Calibrated Sensitivity Models,” *Biometrika* 113(2), asag001. DOI: [10.1093/biomet/asag001](https://doi.org/10.1093/biomet/asag001). | Interpretable calibrated sensitivity parameters, benchmarking against measured confounding, and inference that accounts for uncertainty in calibration. | This is direct prior art and a warning: the constants in RAIA's contamination/model-approximation theorem must be empirically or scientifically calibrated. They cannot simply be declared to obtain a useful sensitivity guarantee. |
| Continuous-outcome partial counterfactual identification | Melnychuk, V., Frauen, D. and Feuerriegel, S. (2023), “Partial Counterfactual Identification of Continuous Outcomes with a Curvature Sensitivity Model,” NeurIPS 36. DOI: [10.52202/075280-1390](https://doi.org/10.52202/075280-1390). | Continuous-outcome counterfactual bounds under a stated curvature sensitivity model. | Supports treating continuous outcomes with explicit sensitivity assumptions; it does not validate RAIA's arbitrary SCM class or finite test family. |
| Bounded concentration | Hoeffding, W. (1963), “Probability Inequalities for Sums of Bounded Random Variables,” *Journal of the American Statistical Association* 58(301), 13–30. DOI: [10.1080/01621459.1963.10500830](https://doi.org/10.1080/01621459.1963.10500830). | Finite-sample concentration for bounded IID variables. | The finite bounded-moment confidence region is Hoeffding plus a union bound over a pre-registered finite test family. This is a direct standard specialization. |
| Anytime-valid and adaptive randomized inference | Howard, S. R., Ramdas, A., McAuliffe, J. and Sekhon, J. (2021), “Time-uniform, nonparametric, nonasymptotic confidence sequences,” *The Annals of Statistics* 49(2), 1055–1080. DOI: [10.1214/20-AOS1991](https://doi.org/10.1214/20-AOS1991). Cook, T., Mishler, A. and Ramdas, A. (2024), “Semiparametric Efficient Inference in Adaptive Experiments,” PMLR 236. [Publisher](https://proceedings.mlr.press/v236/cook24a.html). | Martingale confidence sequences, optional stopping, and inference for adaptive randomized experiments. | The SATE and superpopulation ATE intervals use bounded predictable martingale differences and summable error allocation. They are specific Hoeffding–Azuma constructions, not a general semiparametric adaptive-experiment result. |
| Counterfactual action credit | Mesnard, T. et al. (2021), “Counterfactual Credit Assignment in Model-Free Reinforcement Learning,” PMLR 139. [Publisher](https://proceedings.mlr.press/v139/mesnard21a.html). | Separating action influence from external randomness and later actions in sequential decision problems. | A causal episode-lesson claim and a counterfactual return-credit claim are different estimands. RAIA should not substitute one for the other. |

### 1.2 Phase 04 theorem inventory

| RAIA result | Classification | Exact assumption boundary |
|---|---|---|
| Observationally equivalent SCMs may imply different interventional effects | Standard impossibility principle; explicit RAIA counterexample | The pair of SCMs is a witness that observational law alone cannot identify the unrestricted effect. It does not show impossibility after interventions or additional structural restrictions. |
| Adjustment identity | Standard theorem | Consistency, conditional exchangeability, and positivity; the adjustment variables must block the relevant confounding. |
| Finite-alphabet method-of-types model confidence set and outer identified-set interval | Standard concentration specialization | IID finite-alphabet observations; true SCM belongs to the declared class; finite model class for simple finite extrema. |
| Arbitrary measurable-space bounded-moment confidence region | Direct Hoeffding/union-bound specialization | IID observations; a finite measurable test family fixed before validation; every feature in [0,1]; true model in declared class. Not uniform over all measurable tests. |
| Contamination/model-approximation interval | Direct triangle-inequality corollary | Observed-law, model-moment and estimand discrepancies must be independently calibrated. No theorem learns these margins. |
| Anytime-valid finite-population SATE interval | Standard martingale Hoeffding–Azuma specialization | Fixed/predictable potential outcomes, known predictable propensities bounded away from 0 and 1, bounded outcomes, consistency, no interference. Target is the running finite-population average. |
| Anytime-valid superpopulation ATE interval | Standard martingale Hoeffding–Azuma specialization | Fresh IID units, context observed before treatment, known predictable propensity, conditional randomization independent of potential outcomes, bounded outcomes, consistency, no interference. Target is a fixed population ATE. |

**Phase 04 novelty conclusion:** no new theorem is claimed. The most important mathematical result for the programme is the explicit distinction between observational non-identifiability and intervention/design-based identification, together with a typed abstention boundary. The bounded-moment method does not solve unrestricted hidden-confounding identification.

---

## 2. Phase 05 — Skill formation and cross-task generalization

### 2.1 Literature map

| Topic | Established literature and exact source | What it supports | Consequence for the RAIA result |
|---|---|---|---|
| Trajectory off-policy evaluation | Precup, D., Sutton, R. S. and Singh, S. (2000), “Eligibility Traces for Off-Policy Policy Evaluation,” ICML. | Likelihood-ratio change of measure and off-policy evaluation. | The trajectory and per-decision importance-sampling identities are standard. |
| Anytime-valid off-policy inference | Waudby-Smith, I., Wu, L., Ramdas, A., Karampatziakis, N. and Mineiro, P. (2024), “Anytime-valid off-policy inference for contextual bandits,” *ACM/IMS Journal of Data Science* 1(3). DOI: [10.1145/3643693](https://doi.org/10.1145/3643693). [arXiv:2210.10768](https://arxiv.org/abs/2210.10768). | Nonparametric, nonasymptotic OPE under adaptive logging policies, martingale confidence sequences, and doubly robust alternatives; the work does not require a known finite maximum importance ratio for its main results. | The RAIA bounded finite-horizon IID holdout bound is deliberately simpler and more restrictive. This paper is a relevant next step for dependent/adaptive trajectories, not an excuse to reuse fixed-sample Hoeffding bounds. |
| Offline skill extraction and hierarchical imitation | Zhu, C., Vanniasinghe, M., Chen, J. and Lee, C.-G. (2026), “Offline Discovery of Interpretable Skills from Multi-Task Trajectories,” arXiv:2602.01018. [arXiv](https://arxiv.org/abs/2602.01018). Harvey, D., Nangue Tasse, G., Rosman, B., Ingram, B. and James, S. (2026), “Unsupervised Hierarchical Skill Discovery,” ICML 2026, PMLR 306, 40711–40737. [PMLR](https://proceedings.mlr.press/v306/harvey26a.html). | Offline discovery, segmentation, and hierarchical/option construction from multi-task or unlabelled trajectories. | These are direct prior art for the broad skill-discovery topic. RAIA's fixed dictionary is an extraction/selection guarantee, not a new unsupervised skill-discovery algorithm. |
| Offline RL and support limitations | Levine, S., Kumar, A., Tucker, G. and Fu, J. (2020), “Offline Reinforcement Learning: Tutorial, Review, and Perspectives on Open Problems,” arXiv:2005.01643. [arXiv](https://arxiv.org/abs/2005.01643). | Dataset support, concentrability, distribution shift, and failure modes of offline policy evaluation/improvement. | Unsupported actions cannot be certified from a logging dataset through importance sampling alone. The overlap and bounded-weight conditions in RAIA are substantive. |
| Temporal abstraction and options | Sutton, R. S., Precup, D. and Singh, S. (1999), “Between MDPs and semi-MDPs: A framework for temporal abstraction in reinforcement learning,” *Artificial Intelligence* 112(1–2), 181–211. DOI: [10.1016/S0004-3702(99)00052-1](https://doi.org/10.1016/S0004-3702(99)00052-1). | Options, termination, duration and semi-MDP Bellman equations. | The option semantics are established. The RAIA paper adds an explicit coupling derivation only for shared option semantics and a deterministic duration cap. |
| Transfer learning | Taylor, M. E. and Stone, P. (2009), “Transfer Learning for Reinforcement Learning Domains: A Survey,” *Journal of Machine Learning Research* 10, 1633–1685. [JMLR](https://jmlr.org/papers/v10/taylor09a.html). | Existing transfer-learning formulations and task correspondence assumptions. | A source-to-target advantage interval is a conditional specialization; it is not a new general transfer principle. |

### 2.2 Phase 05 theorem inventory

| RAIA result | Classification | Exact assumption boundary |
|---|---|---|
| Fixed-policy discounted-MDP simulation and 2-policy advantage shift | Standard simulation-lemma corollary | Common finite state/action semantics, discount, initial law, bounded rewards, uniform reward/transition discrepancy; fixed skill and baseline policies. |
| Finite-dictionary extraction | Standard finite-class selection specialization | Fixed finite nonempty dictionary; extraction data selects the candidate; independent validation data certifies it. Guarantee is only within dictionary. |
| Per-decision importance-sampling identity | Standard change-of-measure identity | Same initial-history law and environment kernels under behaviour/target; support/positivity on all target-supported actions. |
| Uniform finite-class per-decision OPE bound | Hoeffding + union-bound specialization | Finite horizon, bounded rewards, IID held-out episodes, known propensity lower bound, fixed finite policy class; weight range can still grow rapidly with horizon. |
| Positive-gain acceptance and applicability domain | Direct confidence-interval decision rule | Target task gets included only if the simultaneous lower endpoint is positive; an unaccepted task is uncertified, not necessarily incompatible. |
| Guarded composition | Direct partition/selector construction | Guards cover and uniquely assign states; policy is well-defined. Component-wise improvement does not imply global improvement if visitation changes. |
| Primitive-to-option kernel coupling | Maximal-coupling + union-bound specialization | Uniform primitive-step TV bound; identical initiation, intra-option, termination and internal randomization semantics on matching histories; aligned observed histories; no task-specific hidden inputs; deterministic duration at most L. |
| Within-option reward bound and semi-MDP value-transfer theorem | Coupling + Bellman contraction corollary | Same premises as above, bounded primitive rewards, discount <1; a different initial-state law adds a separate TV term. |

**Phase 05 novelty conclusion:** no new general skill-discovery, OPE or options theorem is claimed. The previously missing primitive-to-option discrepancy is now derived for a precise bounded-duration/shared-semantics setting. Removing the duration cap or allowing task-specific hidden controller state invalidates this proof and needs a new coupling/tail argument.

---

## 3. Phase 06 — Continual learning and knowledge stability

### 3.1 Literature map

| Topic | Established literature and exact source | What it supports | Consequence for the RAIA result |
|---|---|---|---|
| Continual learning and stability–plasticity | Wang, L., Zhang, X., Su, H. and Zhu, J. (2024), “A Comprehensive Survey of Continual Learning: Theory, Method and Application,” *IEEE TPAMI* 46(8), 5362–5383. DOI: [10.1109/TPAMI.2024.3367329](https://doi.org/10.1109/TPAMI.2024.3367329). | Stability, plasticity, catastrophic forgetting and resource-efficiency research. | Retention, new acquisition, memory and regret are separate system objectives. |
| Memory-constrained continual learning | Fini, E., Lathuilière, S., Sangineto, E., Nabi, M. and Ricci, E. (2020), “Online Continual Learning under Extreme Memory Constraints,” ECCV. DOI: [10.1007/978-3-030-58604-1_43](https://doi.org/10.1007/978-3-030-58604-1_43). Bhattacharjee, R. and Mahajan, G. (2022), “Learning what to remember,” ALT, PMLR 167, 70–89. [PMLR](https://proceedings.mlr.press/v167/bhattacharjee22a.html). | Memory-constrained retention and regret-aware memory selection. | A finite slot count is not a bit-cost or compression model. The RAIA admission policy is explicit but not optimal. |
| Fixed-share tracking regret | Herbster, M. and Warmuth, M. K. (1998), “Tracking the Best Expert,” *Machine Learning* 32, 151–178. DOI: [10.1023/A:1007424614876](https://doi.org/10.1023/A:1007424614876). | Switch-count-dependent tracking regret for a changing best expert using fixed share. | The RAIA fixed-share theorem is standard. It exposes K≤C, horizon T, and switch count S for an active validated-skill pool. |
| Bandit feedback and Exp3 | Auer, P., Cesa-Bianchi, N., Freund, Y. and Schapire, R. E. (2002), “The Nonstochastic Multiarmed Bandit Problem,” *SIAM Journal on Computing* 32(1), 48–77. DOI: [10.1137/S0097539701398375](https://doi.org/10.1137/S0097539701398375). | Adversarial bandit algorithms and expected regret, including Exp3. | The RAIA Exp3 theorem is a fixed-comparator alternative only. It is not switching-aware bandit tracking. |
| Expert advice and exponential weights | Freund, Y. and Schapire, R. E. (1997), “A Decision-Theoretic Generalization of On-Line Learning and an Application to Boosting,” *JCSS* 55(1), 119–139. DOI: [10.1006/jcss.1997.1504](https://doi.org/10.1006/jcss.1997.1504). Cesa-Bianchi, N. and Lugosi, G. (2006), *Prediction, Learning, and Games*, Cambridge University Press. | Full-information Hedge/exponential-weights potential analysis. | The fixed-pool Hedge theorem is standard, and its comparator is best fixed skill within each epoch. |
| Loss of plasticity | Dohare, S. et al. (2024), “Loss of plasticity in deep continual learning,” *Nature* 632, 768–774. DOI: [10.1038/s41586-024-07711-7](https://doi.org/10.1038/s41586-024-07711-7). | Loss of acquisition ability is distinct from forgetting previously learned tasks. | The stability–plasticity accounting should not treat preservation as the only continual-learning objective. |
| Recent systematic review | Yang, Q., Wang, L., Wicker, J. and Dobbie, G. (2026), “Continual learning: A systematic literature review,” *Neural Networks* 195, article 108226. DOI: [10.1016/j.neunet.2025.108226](https://doi.org/10.1016/j.neunet.2025.108226). | Survey of work through 2025 and contemporary continual-learning settings. | Supports a cautious novelty assessment; this review is a map, not primary evidence for a particular theorem. |

### 3.2 Phase 06 theorem inventory

| RAIA result | Classification | Exact assumption boundary |
|---|---|---|
| Protected registry admission with separate archive budget | Direct finite-set invariant | Protected set fits in C; every eviction writes required provenance; candidate is already validated; infeasible archive operation is refused. |
| DAG dependency path-sum and policy-head return sensitivity | Standard Lipschitz composition + MDP simulation corollary | Complete execution DAG, local Lipschitz constants, certified parameter movement, correct policy-head metric. No concrete neural architecture has been certified. |
| Fixed-share switch regret | Standard Herbster–Warmuth result, specialized to skills | Full-information feedback; active pool fixed within an epoch; K≤C; T rounds; comparator makes S switches. |
| Registry projection/approximation penalty | Direct algebraic decomposition | An explicit projection from global comparator skills to active registry; the loss gap is charged rather than hidden. |
| Omitted-skill lower bound | Direct adversarial/counting construction | One slot per skill and no mid-epoch loading; an omitted comparator can be made uniquely optimal and incur regret T. |
| Exp3 fixed-comparator regret | Standard adversarial-bandit result | Only chosen loss observed; fixed comparator in active pool; not switching-aware. |
| Stability–plasticity aggregate inequality | Telescoping consequence | A common utility scale and separately justified gain and protected-drift certificates. |

**Phase 06 novelty conclusion:** no new tracking-regret, bandit, or stability theorem is claimed. The useful RAIA specialization is the transparent accounting of active capacity, switching, unavailable-comparator loss, archive capacity, and protected behavioural drift as distinct quantities.

---

## 4. Novelty-risk register

| Candidate | Classification | Why |
|---|---|---|
| SCM adjustment and potential-outcome identities | **Standard** | Established causal inference. |
| Observational non-identifiability example | **Standard principle / explicit example** | The construction is a witness, not a general new impossibility theorem. |
| Finite-alphabet method-of-types region | **Standard** | Method-of-types concentration. |
| Arbitrary-measurable-space bounded-moment region | **Specialization** | Hoeffding plus finite union bound over pre-registered tests. |
| Contamination/model-approximation interval | **Direct corollary** | Triangle inequality; calibration constants are premises. |
| Adaptive SATE and superpopulation ATE confidence sequences | **Specialization** | Bounded martingale differences, conditional Hoeffding–Azuma and summable error allocation. |
| Finite-dictionary skill extraction | **Specialization** | Finite-class empirical selection with independent validation; no discovery outside the dictionary. |
| Per-decision OPE | **Standard / specialization** | Standard change of measure, bounded importance weights, Hoeffding and union bound. |
| Primitive-to-option coupling | **Specialization; prior-art comparison still useful** | Maximal coupling and a union bound under a deterministic duration cap and shared option semantics. No novelty claim. |
| Fixed-share tracking regret | **Standard** | Herbster–Warmuth fixed-share algorithm. |
| Registry approximation penalty | **Direct corollary** | Add/subtract projected comparator loss and charge the missing-skill gap. |
| Omitted-skill capacity lower bound | **Direct adversarial construction** | One-slot counting argument under no-reload semantics. |
| Exp3 fixed-comparator alternative | **Standard** | Adversarial bandit algorithm. |
| DAG path-sum sensitivity | **Standard composition argument** | Induction over a DAG with local Lipschitz constants. |
| End-to-end RAIA Revocable Experience Coherence theorem | **Unsupported as a general theorem** | Statistical causal validity, option transfer, memory admission, complete dependency coverage, selective unlearning and complexity must be modelled jointly. No such end-to-end theorem is claimed in this package. |

No candidate is classified “potentially new but unverified” because no candidate has been established to be genuinely beyond the cited prior art. A future novelty submission requires a theorem-level comparison with the closest result, a strictly stronger or different guarantee, and a counterexample showing why its assumptions/conclusion are not already implied by known results.

---

## 5. Impossibility and failure boundaries to retain in Paper B

1. **Causal non-identifiability:** identical observational distributions can correspond to different interventional effects. Without intervention or structural restrictions, observational logs alone cannot select the true effect.
2. **Finite test family:** a finite moment signature does not identify an arbitrary probability law or give uniform confidence over all measurable test functions.
3. **Uncalibrated hidden confounding:** a sensitivity interval with arbitrary uncalibrated constants does not provide a useful data-derived guarantee.
4. **Off-policy support failure:** if a target action is absent from behaviour support, its return is not identified by the importance-sampling estimator.
5. **Finite dictionary:** an extraction theorem cannot guarantee an optimal skill outside its candidate set.
6. **Option semantics:** if duration is unbounded, termination rules differ, or task-specific hidden state drives an option, the stated bounded-duration coupling proof does not apply.
7. **Memory capacity:** with no mid-epoch loading, an omitted skill can be made uniquely optimal, producing linear regret against that skill.
8. **Bandit tracking:** the full-information fixed-share bound does not apply when only selected-skill feedback is observed; Exp3 here compares against a fixed active skill only.
9. **Behavioural retention:** a stored record can remain unchanged while shared model parameters change its executable behaviour. The DAG guarantee is conditional on complete dependency coverage and valid quantitative constants.

## 6. Completion decision

The programme's Phase 04–06 conditional mathematical deliverables are completed in the attached papers and foundations. The remaining open items are explicitly assumption-expansions or implementation/empirical obligations, not hidden steps required for the proved conditional statements.

The work does **not** claim:
- an unrestricted causal identification theorem;
- general policy discovery from arbitrary trajectories;
- safe off-policy evaluation without support;
- option transfer for arbitrary/unbounded option semantics;
- optimal memory allocation;
- bandit tracking regret against a changing comparator;
- a verified behavioural guarantee for a deployed neural system;
- selective unlearning or revocation (these belong to later phases);
- the end-to-end Revocable Experience Coherence theorem;
- external peer review or theorem-level novelty.


## 7. 15 December extension audit — new theorem candidates and reference checks

### 7.1 Additional theorem classifications

| Candidate | Classification | Boundary |
|---|---|---|
| Countable bounded-test confidence region | **Standard countable-union-bound specialization** | Fixed pre-registered countable test family; summable weights. No uncountable VC/pseudodimension result. |
| Sequential doubly robust per-decision OPE | **Established estimator specialization** | Independent nuisance fitting; for each policy, either the behaviour propensity is correct on target support or the target Bellman Q function is correct; finite horizon, bounded score, IID holdout. |
| ESS | **Diagnostic, not a theorem of coverage** | Weight concentration only; no support or confidence guarantee by itself. |
| Clipped IS bias term | **Direct expectation identity and bound** | Nonnegative rewards and clipped prefix weights; the upper tail term must be independently or separately validly bounded. |
| Availability-segmented fixed-share | **Conservative epoch reduction** | Reset on every constant availability segment; comparator available each round; can be linear for frequent availability changes. Not a general sleeping-experts algorithm. |
| Weighted storage-capacity regret | **Direct capacity substitution** | Persistent per-skill storage cost plus selector metadata; minimum cost gives a cardinality bound. No compressed representation/retrieval-fidelity result. |

No added candidate is considered potentially novel but unverified. The doubly robust estimator, fixed-share, sleeping-experts literature, per-decision IS, importance-weight diagnostics, clipping trade-offs, and finite budget arguments all have established prior art. No novelty or priority claim is made.

### 7.2 Official proceedings cross-checks for index-inconclusive entries

The reference checker marked four positions as could-not-check because its indexed match was a preprint or did not conclusively identify the publisher proceedings release. The following official proceedings pages confirm the cited publication metadata:

- Cook, Mishler and Ramdas (2024), *Semiparametric Efficient Inference in Adaptive Experiments*, PMLR 236:1033–1064: https://proceedings.mlr.press/v236/cook24a.html.
- Bhattacharjee and Mahajan (2022), *Learning What to Remember*, PMLR 167:70–89: https://proceedings.mlr.press/v167/bhattacharjee22a.html.
- Harvey et al. (2026), *Unsupervised Hierarchical Skill Discovery*, PMLR 306:40711–40737: https://proceedings.mlr.press/v306/harvey26a.html.
- Thomas and Brunskill (2016), *Data-Efficient Off-Policy Policy Evaluation for Reinforcement Learning*, PMLR 48:2139–2148: https://proceedings.mlr.press/v48/thomasa16.html.

The official PMLR page also confirms Jiang and Li's *Doubly Robust Off-policy Value Evaluation for Reinforcement Learning* as PMLR 48, 652–661, 2016: https://proceedings.mlr.press/v48/jiang16.html. Its preprint/index year must not be substituted for the proceedings year.

Additional independent identity checks:
- The official author-hosted page for Hernán and Robins gives their recommended citation as *Causal Inference: What If* (2020), Boca Raton: Chapman & Hall/CRC: https://miguelhernan.org/whatifbook.
- The official PMLR page confirms Mesnard et al.'s title, authors, pages and 2021 conference record: https://proceedings.mlr.press/v139/mesnard21a.html.
- Carnegie Mellon's publication page confirms Ziebart et al.'s *Maximum Entropy Inverse Reinforcement Learning*, AAAI 2008, pages 1433–1438: https://publications.ri.cmu.edu/maximum-entropy-inverse-reinforcement-learning.
- The CEMMAP publisher page dates Canay and Shaikh's CWP05/16 working paper to 29 January 2016: https://cemmap.ac.uk/publication/practical-and-theoretical-advances-in-inference-for-partially-identified-models/.
- The JASA publisher issue page confirms Dorn, Guo and Kallus in volume 120, issue 549 (2025), pages 331–342, first published online 24 April 2024: https://www.tandfonline.com/doi/abs/10.1080/01621459.2024.2335588.

The saved Manusights audit processed 37/37 bibliography positions: 33 resolved, 4 could not be checked by its indexed sources. No item was classified by that run as retracted, not found, metadata mismatch, expression of concern, correction-issued or journal-flagged. This is not a claim that every item received a retraction/correction notice check: DOI-less entries and some preprint deposit records did not. The checker assesses reference identity/metadata, not whether the source supports the manuscript's specific claim.
