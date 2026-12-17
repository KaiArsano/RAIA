# Phase 05 — Targeted Literature Review

**Review date:** 2026-12-13  
**Disposition:** Foundational transfer and simulation ingredients are established; no novelty claim.

## 1. MDP simulation and policy-value sensitivity

Strehl and Littman analyse how reward and transition discrepancies between discounted MDPs bound the value difference of a fixed policy. Their Lemma 1 uses the Bellman equations, the triangle inequality, and a bound on the L1 distance between transition distributions. Phase 05 uses the same established simulation argument, expressed with event-supremum total variation (one half of L1 for finite distributions), and states the constants under an explicit reward bound.

- Alexander L. Strehl and Michael L. Littman, “An Analysis of Model-Based Interval Estimation for Markov Decision Processes,” Journal of Computer and System Sciences 74 (2008), 1309–1331. https://doi.org/10.1016/j.jcss.2007.08.009
- RL Theory monograph, simulation lemma for MDPs: https://rltheorybook.github.io/rl_monograph_AJK.pdf

## 2. Transfer learning for reinforcement learning

Taylor and Stone survey transfer learning in reinforcement-learning domains, including the choice of what knowledge to transfer, when to transfer, and how to transfer. The survey makes clear that cross-task reuse is an established research area. The Phase 05 contribution is therefore scoped as a particular conditional certificate connecting a declared task-distance bound to a source-versus-baseline advantage interval, not as the first theory of transfer learning.

- Matthew E. Taylor and Peter Stone, “Transfer Learning for Reinforcement Learning Domains: A Survey,” Journal of Machine Learning Research 10 (2009), 1633–1685. https://jmlr.org/papers/v10/taylor09a.html

## 3. Hierarchical reinforcement learning

The options framework formalizes temporally extended actions and links MDPs with semi-MDPs. A state-guarded policy partition is narrower: it selects a skill based on a state guard but does not model option duration, stochastic termination, or the resulting semi-Markov transition law. This difference is recorded as an explicit limitation rather than being treated as a new hierarchy theorem.

- Richard S. Sutton, Doina Precup, and Satinder Singh, “Between MDPs and semi-MDPs: A framework for temporal abstraction in reinforcement learning,” Artificial Intelligence 112 (1999), 181–211. https://doi.org/10.1016/S0004-3702(99)00052-1

## 4. Prior-art decision

The fixed-policy simulation bound, policy transfer, and temporally extended options all have substantial prior art. The 2δ advantage-shift argument follows directly by applying a fixed-policy value bound to the skill and the baseline. The source-evaluation interval adds an explicit uncertainty term but does not change this conclusion.

**Decision:** no novelty or priority claim. A future novelty investigation would need a nontrivial result beyond simulation bounds, standard transfer learning, option composition, and confidence-interval arithmetic.


## 2026-12-14 — Trajectory OPE and semi-MDP extension

- Precup, Sutton, and Singh (2000), “Eligibility Traces for Off-Policy Policy Evaluation,” ICML. Importance weighting/change of measure is established; the finite-horizon episode ratio and bounded-weight Hoeffding radius here are a restricted RAIA derivation.
- Waudby-Smith, Wu, Ramdas, Karampatziakis, and Mineiro (2024), “Anytime-valid off-policy inference for contextual bandits,” *ACM/IMS Journal of Data Science* 1(3). DOI: https://doi.org/10.1145/3643693. This establishes richer anytime-valid off-policy inference under its own martingale framework; the current RAIA result intentionally uses a simpler bounded finite-horizon holdout construction.
- Sutton, Precup, and Singh (1999), “Between MDPs and semi-MDPs: A Framework for Temporal Abstraction in Reinforcement Learning,” *Artificial Intelligence* 112(1–2), 181–211. DOI: https://doi.org/10.1016/S0004-3702(99)00052-1. Option and semi-MDP semantics are standard; a comparison theorem over the joint duration/terminal-state kernel is derived explicitly in the extension.

Candidate extraction and evaluation are separated by independent data. The OPE theorem requires finite horizon, finite candidate class, known logging propensities with target support, and bounded importance weights. The semi-MDP theorem assumes the direct option-kernel discrepancy rather than deriving it from primitive-step errors. These limitations are not hidden.


## 2026-12-14 — Skill discovery, per-decision OPE, and option coupling

- **Precup, Sutton, and Singh (2000),** “Eligibility Traces for Off-Policy Policy Evaluation,” ICML. The prefix likelihood-ratio identity underlying per-decision importance sampling is established off-policy evaluation machinery.
- **Waudby-Smith, Wu, Ramdas, Karampatziakis, and Mineiro (2024),** “Anytime-valid off-policy inference for contextual bandits,” *ACM/IMS Journal of Data Science* 1(3), 1–42. DOI: https://doi.org/10.1145/3643693; arXiv: https://arxiv.org/abs/2210.10768. The paper develops nonparametric anytime-valid OPE under adaptive logging policies, with martingale confidence sequences and doubly robust variants, without requiring a known uniform importance-weight bound. This is stronger than the deliberately simpler bounded finite-horizon IID holdout result in the current RAIA package; it is an obvious next reference for general dependent/adaptive logs.
- **Zhu, Vanniasinghe, Chen, and Lee (2026),** “Offline Discovery of Interpretable Skills from Multi-Task Trajectories,” arXiv:2602.01018. https://arxiv.org/abs/2602.01018. This is direct prior art for offline skill segmentation, option construction, and hierarchical imitation from multi-task trajectories.
- **Harvey, Nangue Tasse, Rosman, Ingram, and James (2026),** “Unsupervised Hierarchical Skill Discovery,” ICML 2026, PMLR 306, 40711–40737. https://proceedings.mlr.press/v306/harvey26a.html. This studies segmentation of unlabelled trajectories into skills and hierarchical composition.
- **Sutton, Precup, and Singh (1999),** “Between MDPs and semi-MDPs: A Framework for Temporal Abstraction in Reinforcement Learning,” *Artificial Intelligence* 112(1–2), 181–211. DOI: https://doi.org/10.1016/S0004-3702(99)00052-1. It supplies the standard option and semi-MDP semantics used here.
- **Levine, Kumar, Tucker, and Fu (2020),** “Offline Reinforcement Learning: Tutorial, Review, and Perspectives on Open Problems,” arXiv:2005.01643. https://arxiv.org/abs/2005.01643. This maps support/concentrability difficulties and failure modes in offline RL.

**Phase 05 novelty disposition:** finite-dictionary selection, per-decision likelihood weighting, finite-class Hoeffding, and the independent selection/validation split are specializations of standard methods. The bounded-duration primitive-to-option inequality is a maximal-coupling/union-bound derivation under common option semantics; no novelty claim is made. Unbounded options, hidden task-specific controllers, and unsupported actions invalidate the stated coupling/evaluation premises.


## 2026-12-15 — Doubly robust OPE, clipping and demonstrations

- **Jiang, N. and Li, L. (2016),** “Doubly Robust Off-policy Value Evaluation for Reinforcement Learning,” ICML 2016, PMLR 48, 652–661. [PMLR proceedings](https://proceedings.mlr.press/v48/jiang16.html). This provides established doubly robust off-policy value evaluation. The RAIA finite-horizon per-decision residual score is a scoped sequential form; it is not claimed as a new estimator.
- **Thomas, P. S. and Brunskill, E. (2016),** “Data-Efficient Off-Policy Policy Evaluation for Reinforcement Learning,” ICML 2016, PMLR 48, 2139–2148. [PMLR proceedings](https://proceedings.mlr.press/v48/thomasa16.html). This is relevant prior art for variance-aware OPE, including the importance of model-based augmentation and finite-sample evaluation.
- **Precup, Sutton, and Singh (2000)** provide the standard likelihood-ratio/per-decision importance-sampling lineage; the finite-sample radius in RAIA is a Hoeffding specialization under bounded horizon and overlap.
- Effective sample size is an established diagnostic for weight concentration, not an independent confidence guarantee. Clipping trades score range for bias; the RAIA interval explicitly adds a separately justified upper bound on its positive tail-bias term.
- Inverse-reward identification is not assumed. **Ng and Russell (2000),** “Algorithms for Inverse Reinforcement Learning,” ICML 2000, and **Ziebart et al. (2008),** “Maximum Entropy Inverse Reinforcement Learning,” AAAI 2008, are representative established approaches. Multiple reward functions can rationalize the same policy/demonstrations under standard reward-shaping ambiguities, so RAIA's stored skill is an executable policy with provenance and validation, not a uniquely inferred latent reward.

**Phase 05 novelty disposition:** finite-class per-decision IS and finite-horizon DR OPE are established-method specializations. The RAIA contribution is the explicit finite-dictionary selection/validation contract and the separate assumptions for positive certification, not a new general OPE estimator.
