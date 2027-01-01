# Phase 10 — Targeted Literature Review

**Scope:** mathematical and algorithmic work on machine-unlearning complexity, sharding, amortized update cost, graph-based deletion, and lower bounds. Published proceedings papers are distinguished from preprints.

## Directly relevant work

1. **Bourtoule et al., “Machine Unlearning” (IEEE S&P 2021), arXiv:1912.03817.** Introduces SISA (sharded, isolated, sliced, aggregated) training to limit the effect of a training point and reduce deletion retraining work. This is direct prior art for structural locality.
2. **Neel, Roth, and Sharifi-Malvajerdi, “Descent-to-Delete: Gradient-Based Methods for Machine Unlearning” (ALT 2021), arXiv:2007.02923.** Gives deletion algorithms for convex models with bounded per-deletion runtime and steady-state error under its assumptions.
3. **Gupta et al., “Adaptive Machine Unlearning” (2021 preprint), arXiv:2106.04378.** Studies adaptive sequences of deletion requests and shows why non-adaptive guarantees may not extend automatically.
4. **Pan, Chien, and Milenkovic, “Unlearning Graph Classifiers with Limited Data Resources” (2022 preprint), arXiv:2211.03216.** Gives a graph-classifier unlearning approach with complexity analysis, providing relevant precedent for graph-structured deletion.
5. **Van Waerebeke et al., “When to Forget? Complexity Trade-offs in Machine Unlearning” (ICML 2025), Proceedings of Machine Learning Research 267, pages 60816–60832.** Establishes minimax upper and lower computation-time bounds for a strongly convex setting and identifies regimes where cheaper unlearning is feasible or impossible. This directly overlaps the roadmap's upper/lower-bound objective. Official proceedings: https://proceedings.mlr.press/v267/van-waerebeke25a.html
6. **Allouah et al., “The Utility and Complexity of In- and Out-of-Distribution Machine Unlearning” (ICLR 2025).** Studies time/space/utility trade-offs and highlights that out-of-distribution deletion can cost more than retraining, even for one sample. Official proceedings: https://proceedings.iclr.cc/paper_files/paper/2025/hash/07bc722f08f096e6ea7ee99349ff0a86-Abstract-Conference.html
7. **Wei et al., “Provable Unlearning in Topic Modeling and Downstream Tasks” (ICLR 2025).** Develops theoretical deletion methods whose computational overhead can be independent of original dataset size under its model assumptions. Official proceedings: https://proceedings.iclr.cc/paper_files/paper/2025/hash/65338cfb603d4871a2c38e53a3e039c9-Abstract-Conference.html
8. **“IDSISA: Influence-Distilled Sharded Training for Efficient Machine Unlearning” (2026 preprint), arXiv:2611.06519.** Studies sharded training and dependency-aware cascading retraining; this is direct prior art for closure-based affected-shard propagation.

## Synthesis and novelty boundary

The literature already includes formal upper/lower complexity analysis, sharding to localize influence, graph-based unlearning, adaptive deletion sequences, and cases where a single deletion costs more than retraining. The Phase 10 result is therefore presented as a transparent RAIA cost-accounting theorem with explicit variables for affected edges, checkpoints, retained information, requests, assurance strength, root lookup, and index lifecycle costs. It is not claimed as a new minimax bound, a new selective-unlearning algorithm, or a novelty/priority result.

The cost comparison now explicitly charges the closure-root lookup per request and charges index construction and cumulative refresh work over the same B-operation horizon as the full-retraining baseline. Index memory remains a separate resource constraint. The theorem's locality premises still require an indexed provenance mechanism; without one, a global scan can dominate the update and destroy the claimed locality advantage.

## References

- Bourtoule et al. (2021): https://arxiv.org/abs/1912.03817
- Neel et al. (2021): https://arxiv.org/abs/2007.02923
- Gupta et al. (2021): https://arxiv.org/abs/2106.04378
- Pan et al. (2022): https://arxiv.org/abs/2211.03216
- Van Waerebeke et al. (ICML 2025): https://proceedings.mlr.press/v267/van-waerebeke25a.html
- Allouah et al. (ICLR 2025): https://proceedings.iclr.cc/paper_files/paper/2025/hash/07bc722f08f096e6ea7ee99349ff0a86-Abstract-Conference.html
- Wei et al. (ICLR 2025): https://proceedings.iclr.cc/paper_files/paper/2025/hash/65338cfb603d4871a2c38e53a3e039c9-Abstract-Conference.html
- IDSISA (2026): https://arxiv.org/abs/2611.06519
