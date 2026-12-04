# Phase 03 — Literature Review and C03-1 Novelty Audit

**Assessment date:** 2026-12-04  
**Decision:** C03-1, as currently stated, is **not supported as a novel theorem**. Its mathematical formulation remains a valid synthesis/specification, but the novelty claim is withdrawn.

## 1. Exact candidate under review

C03-1 combines:
1. A history representation determined by conditional laws of future outcomes for a declared query family.
2. An exact predictive quotient that merges histories with identical future-query laws.
3. An independent sidecar retaining registered provenance/lineage.
4. An approximate predictive condition in total variation, with a bounded-utility expectation-loss guarantee.

The comparison is theorem-level: the question is whether these combined properties establish a nontrivial result beyond existing predictive-state, state-abstraction, rate-distortion, and provenance results. Finding no paper with identical notation or packaging would not, by itself, establish novelty.

## 2. Direct prior art on predictive minimality

### 2.1 Predictive state representations

Littman and Sutton's *Predictive Representations of State* (NeurIPS 2001) represents state through predictions of future observable events. Predictive-state representations are therefore a direct antecedent to C03-1's use of a family of future-query laws. C03-1 cannot claim to introduce predictive-state representations or prediction-defined state.

- Proceedings: https://proceedings.neurips.cc/paper/2001/hash/1e4d36177d71bbb3558e43af9577d70e-Abstract.html

### 2.2 Causal states and minimal history partitions

Shalizi and Crutchfield's *Computational Mechanics: Pattern and Prediction, Structure and Simplicity* (1999) defines causal states by predictive equivalence of histories and establishes the minimal predictive representation under its process assumptions. This is close to the quotient of histories by equality of future conditional laws.

- Paper: https://arxiv.org/abs/cond-mat/9907176

Zhang et al., *Learning Causal State Representations of Partially Observable Environments* (2019; revised 2021), describe causal states as the coarsest partition of action-observation histories for predicting future observations in partially observable environments. Their continuous approximation connects to bisimulation and value-function guarantees under stated Lipschitz assumptions.

- Paper: https://arxiv.org/abs/1906.10437

### 2.3 Predictive state is itself a minimal sufficient statistic

Wang and Dai, *From Source Reconstruction to Predictive State Preservation: An Information-Theoretic Framework for AI-Native Communication* (arXiv preprint, 2026-09-01), define the predictive state as the conditional distribution of a specified future given a source observation and shared context. They prove its sufficiency and minimality for exact predictive preservation. They further distinguish finite-horizon predictive states from a full-future predictive state, and establish recursive closure for the full-future state under their standard-Borel assumptions.

This is the closest direct result to the central predictive-statistic/minimality portion of C03-1. Expressing the predictive statistic as its equivalence-class quotient does not create a different minimality theorem.

- Preprint: https://arxiv.org/abs/2609.01131
- Full text: https://arxiv.org/html/2609.01131

## 3. Prior art on task-relative and approximate compression

Dubois, Bloem-Reddy, Ullrich, and Maddison, *Lossy Compression for Lossless Prediction* (NeurIPS 2021), characterize the bit rate required to preserve performance over families of downstream predictive tasks satisfying a declared invariance structure. Their rate-invariance result concerns approximate predictive loss and the information required to retain task-relevant distinctions. This establishes that task-relative predictive compression and predictive-rate guarantees are already studied.

- Paper: https://arxiv.org/abs/2106.10800
- NeurIPS proceedings: https://proceedings.neurips.cc/paper/2021/hash/4f5c422f4d49a5a807eda27434231040-Abstract.html

Walsh, *Support sufficiency as action-sufficient compression: a single-cycle rate-regret formulation* (arXiv preprint, 2026-05-28), defines the coarsest exact action-sufficient quotient by policy equivalence and formulates approximate compression using expected policy regret as a rate-distortion problem. It is directly relevant to any claim that an experience representation must retain distinctions needed for future action rather than merely immediate reward.

- Preprint: https://arxiv.org/abs/2606.09858

Rosas, *Adaptive state-action abstractions via rate-distortion* (arXiv preprint, 2026-06-04), combines state-action abstraction, rate-distortion, and bisimulation-based performance error certificates, including adaptive changes in abstraction granularity.

- Preprint: https://arxiv.org/abs/2606.06123

## 4. Prior art on provenance and lineage

Data provenance and lineage are mature topics independently of predictive-state theory. Leybovich and Shmueli, *ML Based Lineage in Databases* (2021), study multi-generation tuple lineage and compact approximate lineage representations. Their focus is database lineage rather than predictive sufficiency, but the work establishes that representing and compressing lineage is not itself new.

- Paper: https://arxiv.org/abs/2109.06339

Singh, Cobbe, and Norval, *Decision Provenance: Harnessing Data Flow for Accountable Systems* (IEEE Access, 2019), discuss exposing inputs, data flows, and downstream effects in algorithmic decision pipelines.

- DOI: https://doi.org/10.1109/ACCESS.2018.2887201
- Repository record: https://www.repository.cam.ac.uk/items/14c68264-4c52-41d9-bf37-1dccc966cdcb

These works do not establish the exact same pairing of a predictive state with a registered-lineage sidecar. However, the absence of an identical pairing is not sufficient to support a theorem-level novelty claim.

## 5. Formal overlap analysis

Let (H) be the history space, (Q) the declared query family, (K_q(\cdot\mid h)) the future-outcome law for query (q), and (L(h)) the registered lineage. Define the predictive profile

[
S_Q(h)=\bigl(K_q(\cdot\mid h)\bigr)_{q\in Q}
]

and the paired representation

[
\Phi(h)=\bigl(S_Q(h),L(h)\bigr).
]

The current exact sidecar claim is the direct product-coordinate fact: equality of paired representations implies equality of the predictive profile and equality of registered lineage. The predictive component's minimality is the already-established predictive-state/causal-state result under the selected query semantics. The pair is the refinement of that quotient by the lineage coordinate; its preservation statement follows directly from equality in a product.

The approximate decision-value guarantee is also standard. With the convention

[
\operatorname{TV}(P,Q)=\sup_B|P(B)-Q(B)|,
]

every measurable utility (u\in[m,M]) satisfies

[
|\mathbb E_Pu-\mathbb E_Qu|
\leq(M-m)\operatorname{TV}(P,Q).
]

The transformation-composition result in Phase 03 follows from the triangle inequality for total variation and transitivity of exact lineage equality. Neither turns the product construction into a new joint theorem.

**Finding:** the C03-1 package, as currently stated, assembles (i) known predictive sufficiency/minimality, (ii) a standard total-variation decision-loss inequality, and (iii) an independent provenance coordinate. The present formulation contains no coupled rate lower bound, nontrivial lineage/prediction trade-off, or recursive optimality theorem that is not already implied by those components.

## 6. Novelty decision

**C03-1 is withdrawn as a novelty claim in its current form.** Its definitions, proofs, and verification fixtures remain valid at their declared scope and may still be useful as RAIA's mathematical specification. The decision is not that no paper uses the exact same phrase. It is that the present claimed properties follow by combining known results and a direct product construction, so they do not support a defensible claim of a new theorem.

This is a targeted literature audit, not a proof that every relevant publication or unpublished manuscript has been found. In particular, the 2026 arXiv works cited above are preprints, and their publication status should be checked again before a later publication or priority claim.

## 7. Separate future research question — not a novelty claim

A more substantive direction to investigate is a **lineage-constrained sequential predictive rate-distortion problem with a changing query family**.

A possible formal setup would contain:
- a history process (H_t);
- a time-indexed future-query family (Q_t);
- conditional future laws (K_{q,t}(\cdot\mid H_t));
- an evolving registered-lineage state (L_t);
- a recursively updated compressed memory (M_t=U_t(M_{t-1},X_t)).

The question would be to characterize the minimum memory/communication rate among recursive representations that recover (L_t) exactly while meeting a declared predictive-distortion bound across the evolving query family. A substantive result must prove a coupled converse/lower bound or necessary-and-sufficient recursive-closure condition that cannot be obtained merely by concatenating a standard predictive representation with a separate lineage field.

This direction is **open and novelty-unestablished**. Predictive rate-distortion, causal rate-distortion, recursive predictive states, and lossless side-information coding already exist, so any eventual theorem must be compared against those theories before it is described as novel.

## 8. Conclusion

Phase 03's mathematical foundation remains intact. C03-1 as currently stated is not a supported novelty claim and is withdrawn as such. The possible sequential, lineage-constrained rate-distortion question is recorded only as a future research target; no novelty is asserted for it.
