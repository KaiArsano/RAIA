# Phase 03 — Candidate C03-1 Novelty Assessment

**Assessment date:** 2026-12-04  
**Candidate:** Provenance-carrying, query-relative predictive quotient for experience records, with an approximate decision-value guarantee.  
**Decision:** **C03-1 is not supported as a novel theorem in its current form.** Retain its definitions as a useful mathematical synthesis, but withdraw it as a novelty claim.

## 1. Exact claim being assessed

The candidate combines four mathematical ingredients:

1. A history (h) is represented by the conditional laws of future outcomes for a declared query family (Q).
2. Histories with identical future-query laws are identified by an exact predictive quotient.
3. Registered source lineage is retained in a separate sidecar.
4. Approximate equality of predictive laws in total variation controls bounded-utility expectation error.

The question is whether this combination establishes a theorem that is materially beyond the existing results, rather than whether every paper uses the same name or notation.

## 2. Closest prior work

### 2.1 Predictive-state minimality is now stated directly

Wang and Dai, *From Source Reconstruction to Predictive State Preservation: An Information-Theoretic Framework for AI-Native Communication* (arXiv, submitted 2026-09-01), define the source-induced predictive state as the conditional distribution of a specified future given the source observation and shared context. They prove that it is sufficient and minimal for exact predictive preservation. They also distinguish fixed-horizon predictive states from a full-future state that is recursively updateable and minimal for preserving the entire future law.

This is a particularly close match to C03-1's core construction: the predictive quotient is the history-indexed version of the same conditional-future-law statistic. Replacing the conditional-law statistic by its equivalence classes does not create a distinct minimality theorem.

- Paper: https://arxiv.org/abs/2609.01131
- Full text: https://arxiv.org/html/2609.01131

### 2.2 Predictive compression and task families are established

Dubois, Bloem-Reddy, Ullrich, and Maddison, *Lossy Compression for Lossless Prediction* (NeurIPS 2021), characterize the bit rate needed to preserve performance over families of downstream predictive tasks invariant under a declared set of transformations. Their rate-invariance theorem relates the required rate to a minimal task-relevant statistic and explicitly studies approximate predictive loss.

This is prior work on preserving a family of future predictive tasks under compression, including a rate characterization. C03-1's query-relative framing is not, by itself, a new compression principle.

- Paper: https://arxiv.org/abs/2106.10800
- NeurIPS proceedings: https://proceedings.neurips.cc/paper/2021/hash/4f5c422f4d49a5a807eda27434231040-Abstract.html

### 2.3 History quotients and approximate decision guarantees are established

Zhang et al., *Learning Causal State Representations of Partially Observable Environments* (2019; revised 2021), describe causal states as the coarsest partition of action-observation histories for predicting future observations in a POMDP. They connect the resulting representations to bisimulation and derive value-function guarantees under stated regularity assumptions.

- Paper: https://arxiv.org/abs/1906.10437

Walsh, *Support sufficiency as action-sufficient compression: a single-cycle rate-regret formulation* (arXiv, 2026-05-28), defines the coarsest exact action-sufficient quotient by policy equivalence and gives an approximate rate-regret formulation. This is close to C03-1's aim of retaining distinctions needed for future decisions rather than merely preserving an episode's text or immediate reward.

- Paper: https://arxiv.org/abs/2606.09858

Rosas, *Adaptive state-action abstractions via rate-distortion* (arXiv, 2026-06-04), combines state-action abstraction, rate-distortion and bisimulation-based value-error control, including adaptive changes in abstraction granularity.

- Paper: https://arxiv.org/abs/2606.06123

### 2.4 Provenance and lineage are established separately

Leybovich and Shmueli, *ML Based Lineage in Databases* (2021), study multi-generation data lineage and approximate lineage representations with bounded per-record vector storage. Singh, Cobbe, and Norval, *Decision Provenance: Harnessing Data Flow for Accountable Systems* (IEEE Access, 2019), develop decision provenance as a way of exposing the inputs, data flows, and downstream effects in algorithmic decision pipelines.

These works do not state C03-1's exact predictive-state pairing, but they establish that provenance/lineage tracking and compact lineage representations are not new concepts.

- ML lineage: https://arxiv.org/abs/2109.06339
- Decision provenance: https://doi.org/10.1109/ACCESS.2018.2887201
- Cambridge repository record: https://www.repository.cam.ac.uk/items/14c68264-4c52-41d9-bf37-1dccc966cdcb

## 3. Why the present combination is not a new theorem

Let (H) be the history space, (Q) the declared query family, (K_q(\cdot\mid h)) the future-outcome law for query (q), and (L(h)) the registered lineage. Define the predictive profile

[
S_Q(h)=\bigl(K_q(\cdot\mid h)\bigr)_{q\in Q}
]

and the combined record

[
\Phi(h)=\bigl(S_Q(h),L(h)\bigr).
]

The stated exact sidecar property is simply the product-coordinate fact that equality of (\Phi(h)) and (\Phi(h')) gives equality of both coordinates. Any representation that preserves both coordinates must refine the equivalence classes of this pair. This follows directly from the definitions; it does not require a new predictive-state theorem.

The approximate utility result is likewise a standard consequence of total variation: if the two future laws for a fixed query are within (\varepsilon) in the convention (\operatorname{TV}(P,Q)=\sup_B|P(B)-Q(B)|), then every measurable utility in ([m,M]) differs in expectation by at most ((M-m)\varepsilon). The composition result uses the standard triangle inequality for total variation and transitivity of exact lineage equality.

The present formulation therefore assembles:
- a known minimal predictive statistic / history abstraction;
- a standard total-variation utility inequality;
- an independent provenance coordinate.

The result is mathematically valid under its assumptions, but the main properties follow separately and combine by a direct product construction. The existing finite fixture confirms examples; it does not provide a new information-theoretic lower bound or an operational compression characterization.

## 4. Important precision about the conclusion

This assessment does **not** claim to have found a prior paper containing the identical sentence or identical notation for a predictive quotient paired with a lineage sidecar. It also does not claim that every possible provenance/prediction interaction has been studied.

The conclusion is narrower and stronger: the current C03-1 statement does not identify a nontrivial theorem beyond the standard predictive sufficiency, state abstraction, total-variation, and provenance components. Merely not finding an identical product construction is insufficient to establish novelty.

**Disposition:** Keep C03-1 as a useful specification of what an experience record should preserve. Do not label its current quotient, sidecar, or TV bound as novel.

## 5. What would constitute a stronger next candidate?

A potentially substantive follow-up is a **lineage-constrained sequential predictive rate-distortion problem with a changing query family**. It would have to couple the constraints rather than merely concatenate them.

A precise research target would start with:
- a history process (H_t);
- a time-indexed future-query family (Q_t);
- conditional future laws (K_{q,t}(\cdot\mid H_t));
- an evolving registered-lineage state (L_t);
- a recursively updated compressed memory (M_t=U_t(M_{t-1},X_t)).

The research question is to characterize the minimum memory or communication rate among recursive representations that (i) recover (L_t) exactly, and (ii) meet a declared predictive-distortion bound uniformly over (q\in Q_t), even as the query family changes with time. A genuinely useful result would need a nontrivial converse/lower bound or necessary-and-sufficient recursive closure condition showing when the optimum is not just the product of an ordinary predictive state and a lineage field.

This direction is **not** being promoted as novel. Predictive rate-distortion, causal rate-distortion, recursive predictive states, and lossless side-information coding are already established areas. The research task is to identify and prove a coupled result that those separate theories do not already imply.

## 6. Audit boundary

This was a targeted literature comparison, not a claim of exhaustive coverage of every publication or unpublished manuscript. The cited 2026 arXiv papers are preprints unless their records identify a peer-reviewed venue. Their dates and status should be checked again before any later publication claim.

The novelty decision applies only to C03-1 as currently stated. It does not retract the definitions, proofs, finite checks, or verification results in the Phase 03 mathematical foundation.
