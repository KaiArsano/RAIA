# Phase 06 — Targeted Literature Review

**Review date:** 2026-12-13  
**Disposition:** bounded-memory continual learning, stability–plasticity, catastrophic forgetting, and regret-aware memory allocation have substantial prior art. No novelty claim.

## 1. Continual-learning theory and stability–plasticity

Wang, Zhang, Su, and Zhu provide a broad survey of continual learning and explicitly organize the field around stability–plasticity, task generalization, and resource efficiency. Their review supports treating these as established research dimensions rather than as new RAIA terminology.

- Liyuan Wang, Xingxing Zhang, Hang Su, and Jun Zhu, “A Comprehensive Survey of Continual Learning: Theory, Method and Application,” IEEE Transactions on Pattern Analysis and Machine Intelligence 46(8), 2024, 5362–5383. https://doi.org/10.1109/TPAMI.2024.3367329

## 2. Memory-constrained continual learning

Fini et al. formulate online continual learning under extreme memory constraints and provide an algorithmic approach based on batch-level distillation. This directly overlaps the Phase 06 concern with retaining past task knowledge under limited memory.

- Enrico Fini, Stéphane Lathuilière, Enver Sangineto, Moin Nabi, and Elisa Ricci, “Online Continual Learning under Extreme Memory Constraints,” ECCV 2020. https://doi.org/10.1007/978-3-030-58604-1_43
- Preprint: https://arxiv.org/abs/2008.01510

Bhattacharjee and Mahajan study a lifelong learner that must select which facts to retain in limited memory and compare it against memory-constrained experts using regret. This is especially relevant to the intersection of a retention policy, finite capacity, and regret.

- Robi Bhattacharjee and Gaurav Mahajan, “Learning what to remember,” Proceedings of the 33rd International Conference on Algorithmic Learning Theory, PMLR 167, 2022, 70–89. https://proceedings.mlr.press/v167/bhattacharjee22a.html

## 3. Catastrophic forgetting versus loss of plasticity

Catastrophic forgetting concerns degradation on previously encountered tasks, while loss of plasticity concerns the learner becoming less capable of acquiring new knowledge. These are related but distinct failure modes. Dohare et al. provide empirical and methodological analysis of loss of plasticity in deep continual learning, reinforcing the need to model retention and acquisition separately.

- Shibhansh Dohare et al., “Loss of plasticity in deep continual learning,” Nature 632, 2024, 768–774. https://doi.org/10.1038/s41586-024-07711-7

## 4. Recent systematic review

Yang, Wang, Wicker, and Dobbie's systematic review, published in March 2026, surveys work from 2010–2025 and discusses causes of catastrophic forgetting and theoretical directions. Its recency makes it a useful map for later novelty review, but not a substitute for examining primary papers relevant to any specific theorem.

- Qinwen Yang, Liyuan Wang, Joerg Wicker, and Gillian Dobbie, “Continual learning: A systematic literature review,” Neural Networks 195 (2026), article 108226. https://doi.org/10.1016/j.neunet.2025.108226

## 5. Novelty decision

Protected-set preservation under a set replacement operation is a direct invariant proof. The finite-capacity lower bound is a counting argument. Cumulative drift is the triangle inequality, and average regret is a normalization identity. These are useful correctness obligations for a formal specification, but they are not claimed as new continual-learning theorems.

Future work could specify a concrete memory-constrained algorithm and derive a nontrivial regret/stability tradeoff under explicit stochastic or adversarial assumptions. That question remains open.


## 2026-12-14 — Bounded admission, dependency sensitivity, and regret extension

- Freund and Schapire (1997), “A Decision-Theoretic Generalization of On-Line Learning and an Application to Boosting,” *Journal of Computer and System Sciences* 55(1), 119–139. DOI: https://doi.org/10.1006/jcss.1997.1504. The fixed-expert exponential-weights/Hedge analysis is standard; the RAIA theorem specifies a fixed validated skill pool per epoch.
- Cesa-Bianchi and Lugosi (2006), *Prediction, Learning, and Games*, Cambridge University Press. Provides the standard expert-advice regret framework and clarifies why comparator and feedback assumptions matter.
- Local Lipschitz composition along a finite acyclic dependency graph is a standard recursive sensitivity argument. The RAIA-specific proof makes the path-sum and no-path condition explicit, but requires a complete execution dependency graph and verified local constants.

The regret theorem is full-information and fixed-pool within each epoch. The dependency theorem does not certify a concrete neural system; its local Lipschitz contracts and changed-parameter set must be established for the actual execution graph.


## 2026-12-14 — Tracking regret and bandit feedback

- **Herbster and Warmuth (1998),** “Tracking the Best Expert,” *Machine Learning* 32, 151–178. DOI: https://doi.org/10.1023/A:1007424614876. This is the direct prior art for fixed-share tracking of a changing best expert with a switch-dependent regret penalty and one weight per expert. The RAIA theorem specializes the bound to validated-skill registries with \(K\leq C\).
- **Auer, Cesa-Bianchi, Freund, and Schapire (2002),** “The Nonstochastic Multiarmed Bandit Problem,” *SIAM Journal on Computing* 32(1), 48–77. DOI: https://doi.org/10.1137/S0097539701398375. This provides standard adversarial-bandit algorithms and regret bounds, including the Exp3 family. The present Exp3 theorem is for a fixed comparator; it is not a switching-aware bandit result.
- **Cesa-Bianchi and Lugosi (2006),** *Prediction, Learning, and Games*, Cambridge University Press. The expert-advice, fixed-share, and bandit frameworks are standard references for the potential arguments.
- The 2026 continual-learning review by Yang et al., *Neural Networks* 195, article 108226, DOI https://doi.org/10.1016/j.neunet.2025.108226, provides a recent map of continual-learning settings, memory constraints, forgetting, and theory directions.

**Phase 06 novelty disposition:** fixed-share tracking, Exp3, expert-switch regret, and the omitted-expert lower-bound construction are standard online-learning/counting results. The RAIA-specific bookkeeping exposes active capacity, comparator switches, registry approximation, provenance capacity, and protected behavioural drift as separate terms. No theorem-level novelty is claimed.


## 2026-12-15 — Availability-aware selection and weighted storage

- **Cortes, C., DeSalvo, G., Gentile, C., Mohri, M., and Yang, S. (2019),** “Online Learning with Sleeping Experts and Feedback Graphs,” ICML 2019, PMLR 97, 1370–1378. [PMLR proceedings](https://proceedings.mlr.press/v97/cortes19a.html). This is established specialist/sleeping-expert prior art. RAIA's current theorem is deliberately weaker: it partitions time into constant-availability segments and resets fixed-share, requiring the comparator to be available on every round. It can be linear when the availability set changes every round; it is not presented as a general sleeping-experts algorithm.
- **Amin, K., Kale, S., Tesauro, G., and Turaga, D. S. (2015),** “Budgeted Prediction with Expert Advice,” AAAI 2015, pp. 2490–2496. DOI: [10.1609/AAAI.V29I1.9621](https://doi.org/10.1609/AAAI.V29I1.9621). This studies a per-round query-cost budget for expert advice, not a persistent registry storage budget. It is adjacent prior art, and its query-budget regret rates are not transferred to RAIA's persistent-storage theorem.

**Phase 06 novelty disposition:** the availability-segmented bound is a reduction to fixed-pool tracking, not a sleeping-expert novelty claim. The weighted-storage cardinality and omitted-skill lower bound are direct consequences of the declared storage-cost/no-reload model. No novelty or priority claim is made.
