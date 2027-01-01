# Phase 10 — Targeted Literature Review

**Scope:** mathematical and algorithmic work on machine-unlearning complexity, sharding, amortized update cost, graph-based deletion, and lower bounds. Preprints are labelled as such rather than treated as peer-reviewed publications.

## Directly relevant work

1. **Bourtoule et al., “Machine Unlearning” (S&P 2021), arXiv:1912.03817.** Introduces SISA (sharded, isolated, sliced, aggregated) training to limit the effect of a training point and reduce deletion retraining work. This is direct prior art for structural locality.
2. **Neel, Roth, and Sharifi-Malvajerdi, “Descent-to-Delete: Gradient-Based Methods for Machine Unlearning” (ALT 2021), arXiv:2007.02923.** Gives deletion algorithms for convex models with bounded per-deletion runtime and steady-state error under its assumptions.
3. **Gupta et al., “Adaptive Machine Unlearning” (2021), arXiv:2106.04378.** Studies adaptive sequences of deletion requests and shows why non-adaptive guarantees may not extend automatically.
4. **Pan, Chien, and Milenkovic, “Unlearning Graph Classifiers with Limited Data Resources” (2022), arXiv:2211.03216.** Gives a graph-classifier unlearning approach with complexity analysis, providing relevant precedent for graph-structured deletion.
5. **Van Waerebeke et al., “When to Forget? Complexity Trade-offs in Machine Unlearning” (2025 preprint), arXiv:2502.17323.** Establishes minimax upper and lower computation-time bounds for a strongly convex setting and identifies regimes where cheaper unlearning is feasible or impossible. This directly overlaps the roadmap's upper/lower-bound objective.
6. **Allouah et al., “The Utility and Complexity of in- and out-of-Distribution Machine Unlearning” (2024/2026 preprint), arXiv:2412.09119.** Studies time/space/utility trade-offs and highlights that out-of-distribution deletion can cost more than retraining, even for one sample.
7. **Wei et al., “Provable unlearning in topic modeling and downstream tasks” (2024 preprint), arXiv:2411.12600.** Develops theoretical deletion methods whose computational overhead can be independent of original dataset size under its model assumptions.
8. **“IDSISA: Influence-Distilled Sharded Training for Efficient Machine Unlearning” (2026 preprint), arXiv:2611.06519.** Studies sharded training and dependency-aware cascading retraining; this is direct prior art for closure-based affected-shard propagation.

## Synthesis and novelty boundary

The literature already includes formal upper/lower complexity analysis, sharding to localize influence, graph-based unlearning, adaptive deletion sequences, and cases where a single deletion costs more than retraining. The Phase 10 result is therefore presented as a transparent RAIA cost-accounting theorem with explicit variables for affected edges, checkpoints, retained information, simultaneous requests, and assurance strength. It is not claimed as a new minimax bound, a new selective-unlearning algorithm, or a novelty/priority result.

The important gap the cost model refuses to hide is the cost of obtaining the affected closure: without an indexed provenance mechanism, a global scan can dominate the update and destroy the claimed locality advantage. Index memory and amortized refresh cost also belong in the comparison.

## References

- Bourtoule et al. (2021): https://arxiv.org/abs/1912.03817
- Neel et al. (2021): https://arxiv.org/abs/2007.02923
- Gupta et al. (2021): https://arxiv.org/abs/2106.04378
- Pan et al. (2022): https://arxiv.org/abs/2211.03216
- Van Waerebeke et al. (2025): https://arxiv.org/abs/2502.17323
- Allouah et al. (2024/2026): https://arxiv.org/abs/2412.09119
- Wei et al. (2024): https://arxiv.org/abs/2411.12600
- IDSISA (2026): https://arxiv.org/abs/2611.06519
