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
