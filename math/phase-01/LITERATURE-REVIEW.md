# Phase 01 — Literature Review and Research Boundaries

**Review status:** Initial focused review; not an exhaustive systematic review.  
**Purpose:** Identify established concepts that the RAIA work must not relabel as novel.

## 1. Modular deep learning

Pfeiffer, Ruder, Vulić and Ponti's *Modular Deep Learning* (TMLR, 2023) surveys modular computation through computation functions, routing functions, aggregation functions, and training settings. Their account explicitly separates the design of modules from how inputs are routed and how module outputs are aggregated. This supports a key Phase 01 decision: parameter-block separation cannot be audited without including routing and aggregation in the complete system boundary.

The survey also reviews parameter composition, input composition, and function composition. A RAIA module definition must therefore specify what kind of composition is meant, rather than using "module" as if it had one universally agreed mathematical meaning.

Source: [Pfeiffer et al., Modular Deep Learning (arXiv:2302.11529)](https://arxiv.org/abs/2302.11529) and [TMLR/OpenReview version](https://openreview.net/forum?id=z9EkXfvxta).

## 2. Modularity has several axes

Sun and Guyon's *Modularity in Deep Learning: A Survey* (2023) organizes modularity around data, task, and model modularity. This matters because a system may have modular task decomposition or data partitioning without having separate model parameters, and a model may have recognizable modules without the task decomposition being behaviorally isolated.

Source: [Sun and Guyon, Modularity in Deep Learning: A Survey (arXiv:2310.01154)](https://arxiv.org/abs/2310.01154).

## 3. Gradient interference

Yu et al.'s *Gradient Surgery for Multi-Task Learning* (NeurIPS 2020) studies detrimental interactions between task gradients and proposes PCGrad. The paper identifies conflicting gradients through their direction and derives local conditions for its method. This is established prior work on optimization interference.

Phase 01 therefore treats gradient conflict as one diagnostic of shared-parameter optimization, not as a complete definition of behavioral non-interference. The output-level metric in FOUNDATIONS.md asks a different question: how much does a declared intervention change the output behavior on another task's domain?

Source: [Yu et al., Gradient Surgery for Multi-Task Learning (NeurIPS 2020)](https://proceedings.neurips.cc/paper/2020/hash/3fe78a8acf5fda99de95303940a2420c-Abstract.html).

## 4. Parameter isolation and transfer

Progressive Neural Networks (Rusu et al., 2016) provide a known architecture that freezes earlier columns and uses lateral connections for transfer. PathNet (Fernando et al., 2017) explores pathways that determine subsets of parameters used and updated for tasks. These are relevant precedents for local update paths and reuse, but neither justifies a general claim that arbitrary disjoint parameter blocks are behaviorally independent.

Sources:
- [Rusu et al., Progressive Neural Networks (2016)](https://arxiv.org/abs/1606.04671).
- [Fernando et al., PathNet (2017)](https://arxiv.org/abs/1701.08734).

## 5. Dependency-based information-flow non-interference

Gouni, Pfenning, and Aldrich's *Structural Information Flow: A Fresh Look at Types for Non-interference* (PACMPL OOPSLA2, 2025) develops a dependency-set-oriented account of information-flow control and proves a non-interference result using a logical relation. This is important adjacent prior art: explicit computation dependencies can support formal invariance guarantees. The Phase 01 expression-tree theorem is an elementary result under pure deterministic semantics; it is not claimed as a novel information-flow result and does not replace the richer type-system treatment in that work.

Source: [Gouni, Pfenning & Aldrich, Structural Information Flow (2025)](https://doi.org/10.1145/3764116).

## 6. Stochastic transition perturbation and task stability

Rudolf and Schweizer's *Perturbation Theory for Markov Chains via Wasserstein Distance* (Bernoulli, 2018) establishes quantitative bounds relating transition-kernel perturbations to differences in Markov-chain distributions under contraction/ergodicity assumptions. The Phase 01 finite-state total-variation recurrence is a finite-state Dobrushin-style specialization: it uses a one-step contraction coefficient and a uniform row-wise kernel perturbation. It is a conditional stability bound, not a claim that every stochastic routing system is contractive.

Source: [Rudolf & Schweizer (2018)](https://doi.org/10.3150/17-BEJ938).

## 7. Training-data influence and attribution limits

Hammoudeh and Lowd's 2024 survey formalizes multiple notions of training-data influence and compares retraining-based and gradient-based estimation methods. It emphasizes that exact influence can be computationally hard in the worst case and that practical estimators depend on assumptions. Phase 02 therefore records batch-step dependency conservatively and does not infer exact per-record causal attribution from aggregate parameter tensors.

Source: [Hammoudeh & Lowd (2024)](https://doi.org/10.1007/S10994-023-06495-7).

## 8. Current research boundary

The literature already covers modular neural computation, task routing, aggregation, parameter-efficient adaptation, gradient conflict, and parameter isolation. The elementary coordinate-update lemma and the telescoping Lipschitz bound in this phase are standard mathematical consequences of their assumptions. They are useful scaffolding, not novelty claims.

C01-1 is withdrawn as a novelty claim in its current broad form. The foundations established in Phase 01 are conditional definitions and guarantees, not a new theorem claim. A future contribution would need a narrower statement that adds a demonstrable guarantee beyond modular computation, information-flow non-interference, stability, and multi-task optimization literature.

## 9. References

1. Pfeiffer, J., Ruder, S., Vulić, I., & Ponti, E. M. (2023). *Modular Deep Learning*. Transactions on Machine Learning Research. https://arxiv.org/abs/2302.11529
2. Sun, H., & Guyon, I. (2023). *Modularity in Deep Learning: A Survey*. https://arxiv.org/abs/2310.01154
3. Yu, T., Kumar, S., Gupta, A., Levine, S., Hausman, K., & Finn, C. (2020). *Gradient Surgery for Multi-Task Learning*. NeurIPS. https://proceedings.neurips.cc/paper/2020/hash/3fe78a8acf5fda99de95303940a2420c-Abstract.html
4. Rusu, A. A., et al. (2016). *Progressive Neural Networks*. https://arxiv.org/abs/1606.04671
5. Fernando, C., et al. (2017). *PathNet: Evolution Channels Gradient Descent in Super Neural Networks*. https://arxiv.org/abs/1701.08734
6. Gouni, H., Pfenning, F., & Aldrich, J. (2025). *Structural Information Flow: A Fresh Look at Types for Non-interference*. PACMPL OOPSLA2. https://doi.org/10.1145/3764116
7. Rudolf, D., & Schweizer, N. (2018). *Perturbation Theory for Markov Chains via Wasserstein Distance*. Bernoulli, 24(4A), 2610–2639. https://doi.org/10.3150/17-BEJ938
8. Hammoudeh, Z., & Lowd, D. (2024). *Training Data Influence Analysis and Estimation: A Survey*. Machine Learning, 113, 2351–2403. https://doi.org/10.1007/S10994-023-06495-7
