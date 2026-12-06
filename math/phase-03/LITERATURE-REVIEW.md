# Phase 03 — Literature Review and C03-1 Novelty Audit

**Assessment date:** 2026-12-04  
**Conclusion:** C03-1 is a useful mathematical synthesis, but its present formulation is **not supported as a novel theorem**. The novelty claim is withdrawn; its definitions and proved properties remain part of the Phase 03 foundation.

## 1. Predictive-state minimality and history abstraction

### Direct prior art published 2026-12-03: contextual transducers for persistent LLM projects

Selvitella, *A contextual transducer Model of AI projects with persistent state*, **Discover Computing** 29, article 967 (version of record published 2026-12-03), directly models persistent LLM projects as deterministic contextual transducers. It defines behavioral equivalence of histories by equality of all future input-output behavior, identifies the context with equivalence classes of histories under a full-context-separation assumption, and states that Proposition 8 is the transducer analogue of Myhill–Nerode. Proposition 10 identifies the context as a minimal predictive representation of the past.

- Publisher article and full abstract: https://link.springer.com/article/10.1007/s10791-026-10905-4
- DOI: https://doi.org/10.1007/s10791-026-10905-4

This is a direct prior-art match for the deterministic recursive history-quotient part of RQ03-1. The new RAIA continuation quotient formalization is therefore treated as a rigorous specialization/specification, not a novel theorem. The paper does not explicitly formulate an evolving provenance field or a stochastic rate-distortion objective; adding lineage as another marked output coordinate is a direct extension and, without a coupled nontrivial bound, does not establish novelty.


Wang and Dai, *From Source Reconstruction to Predictive State Preservation: An Information-Theoretic Framework for AI-Native Communication* (arXiv preprint, 2026-09-01), define the predictive state as the conditional distribution of a specified future given the source observation and shared context. They prove sufficiency and minimality for exact predictive preservation, explicitly describe the target-conditioned quotient induced by prediction, and distinguish fixed-horizon predictive states from a recursively closed full-future state.

- Official arXiv record: https://arxiv.org/abs/2609.01131
- Full text: https://arxiv.org/html/2609.01131

Littman and Sutton, *Predictive Representations of State* (NeurIPS 2001), represent states through predictions of future observable events.

- Proceedings: https://proceedings.neurips.cc/paper/2001/hash/1e4d36177d71bbb3558e43af9577d70e-Abstract.html

Shalizi and Crutchfield, *Computational Mechanics: Pattern and Prediction, Structure and Simplicity* (preprint 1999; journal publication 2001), establish causal states as minimal predictive representations of histories under their process assumptions.

- Paper: https://arxiv.org/abs/cond-mat/9907176
- Journal DOI: https://doi.org/10.1023/A:1010388907793

Zhang et al., *Learning Causal State Representations of Partially Observable Environments* (2019; revised 2021), describe causal states as the coarsest partition of action-observation histories for future prediction in partially observable environments and connect approximate representations to bisimulation/value guarantees under stated assumptions.

- Paper: https://arxiv.org/abs/1906.10437

## 2. Predictive compression and approximate decision guarantees

Dubois, Bloem-Reddy, Ullrich, and Maddison, *Lossy Compression for Lossless Prediction* (NeurIPS 2021), characterize the bit rate required to preserve performance over families of predictive tasks invariant under declared transformations. Their Rate-Invariance result covers task-relative predictive compression and approximate predictive loss.

- Paper: https://arxiv.org/abs/2106.10800
- Proceedings: https://proceedings.neurips.cc/paper/2021/hash/4f5c422f4d49a5a807eda27434231040-Abstract.html

Walsh, *Support sufficiency as action-sufficient compression: a single-cycle rate-regret formulation* (arXiv preprint, 2026-05-28), defines a coarsest action-sufficient quotient by policy equivalence and formulates approximate action preservation as a rate-regret problem.

- Preprint: https://arxiv.org/abs/2606.09858

Rosas, *Adaptive state-action abstractions via rate-distortion* (arXiv preprint, 2026-06-04), combines adaptive state-action abstraction, rate-distortion, and bisimulation-based performance certificates.

- Preprint: https://arxiv.org/abs/2606.06123

## 3. Provenance and lineage

Leybovich and Shmueli, *ML Based Lineage in Databases* (2021), study multi-generation data lineage and compact approximate lineage representations.

- Paper: https://arxiv.org/abs/2109.06339

Singh, Cobbe, and Norval, *Decision Provenance: Harnessing Data Flow for Accountable Systems* (IEEE Access, 2019), develop decision provenance for exposing inputs, data flows, and downstream effects in algorithmic decision pipelines.

- DOI: https://doi.org/10.1109/ACCESS.2018.2887201
- Repository record: https://www.repository.cam.ac.uk/items/14c68264-4c52-41d9-bf37-1dccc966cdcb

These provenance works do not state the exact predictive-state/lineage-sidecar pairing used by RAIA, but they establish that data lineage and decision provenance are existing fields.

## 4. Why C03-1 is not a new theorem as written

Let H be the history space, Q the declared query family, K_q the conditional future-outcome law for query q, and L(h) the registered lineage. The predictive profile is

\[
S_Q(h)=\bigl(K_q(\cdot\mid h)\bigr)_{q\in Q},
\]

and the paired representation is

\[
\Phi(h)=\bigl(S_Q(h),L(h)\bigr).
\]

Equality of the pair preserves each coordinate. Thus the exact lineage-sidecar claim is a direct product-coordinate property. The predictive component is already covered by predictive-state/causal-state sufficiency and minimality results. The bounded-utility guarantee follows from the standard total-variation inequality

\[
|\mathbb E_Pu-\mathbb E_Qu|
\leq (M-m)\operatorname{TV}(P,Q)
\]

for measurable u in [m,M] under the convention \(\operatorname{TV}(P,Q)=\sup_B|P(B)-Q(B)|\). The composition result follows from the triangle inequality for total variation and exact equality of the lineage coordinate.

The current combination therefore assembles established predictive minimality, a standard TV decision-loss inequality, and an independent provenance coordinate. It does not establish a nontrivial joint rate lower bound, lineage/prediction trade-off, or operational compression theorem beyond that product construction.

## 5. Novelty decision and future question

**C03-1 is withdrawn as a novelty claim in its current form.** Its definitions, proofs, Lean formalization, and finite verification remain valid at their declared scope. The absence of an identical paper title or notation is not sufficient evidence of a novel theorem.

A separate research question is recorded as RQ03-1: characterize lineage-constrained sequential predictive rate-distortion when the future-query family changes over time and the compressed memory must update recursively. It would require a coupled converse/lower bound or a necessary-and-sufficient recursive-closure result that does not reduce to concatenating an ordinary predictive state with a separate lineage field. This question is open and **not claimed as novel**.

For the detailed comparison, formal overlap argument, assumptions, and caveats about the scope of this audit, see [NOVELTY-ASSESSMENT.md](NOVELTY-ASSESSMENT.md).
