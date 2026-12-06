# Phase 03 — Candidate C03-1 Novelty Assessment

**Assessment date:** 2026-12-04  
**Candidate:** Provenance-carrying, query-relative predictive quotient for experience records, with an approximate decision-value guarantee.  
**Decision:** **C03-1 is not supported as a novel theorem in its current form.** Retain its definitions as a useful mathematical synthesis, but withdraw it as a novelty claim.

## 1. Exact claim being assessed

The candidate combines four mathematical ingredients:

1. A history \(h\) is represented by the conditional laws of future outcomes for a declared query family \(Q\).
2. Histories with identical future-query laws are identified by an exact predictive quotient.
3. Registered source lineage is retained in a separate sidecar.
4. Approximate equality of predictive laws in total variation controls bounded-utility expectation error.

The question is whether this combination establishes a theorem materially beyond existing results, rather than whether every paper uses the same name or notation.

## 2. Closest prior work

### 2.1 Predictive-state minimality is now stated directly

Wang and Dai, *From Source Reconstruction to Predictive State Preservation: An Information-Theoretic Framework for AI-Native Communication* (arXiv preprint submitted 2026-09-01), define the source-induced predictive state as the conditional distribution of a specified future given the source observation and shared context. They prove that it is sufficient and minimal for exact predictive preservation. The paper explicitly describes this state as the target-conditioned quotient induced by the prediction objective. It also distinguishes fixed-horizon predictive states from a full-future state that is recursively updateable and minimal for preserving the entire future law.

This is the closest direct overlap with C03-1's predictive-statistic/minimality claim. A quotient of histories under equality of all declared future-query laws is the same basic predictive-equivalence construction, specialized to the history/query notation. Replacing the conditional-law statistic by its equivalence classes does not create a distinct minimality theorem.

- Official arXiv record: https://arxiv.org/abs/2609.01131
- Full text: https://arxiv.org/html/2609.01131

### 2.2 Predictive-state representations and causal states

Littman and Sutton's *Predictive Representations of State* (NeurIPS 2001) represents state through predictions of future observable events. Predictive-state representations are a direct antecedent to C03-1's use of a family of future-query laws.

- Proceedings: https://proceedings.neurips.cc/paper/2001/hash/1e4d36177d71bbb3558e43af9577d70e-Abstract.html

Shalizi and Crutchfield's *Computational Mechanics: Pattern and Prediction, Structure and Simplicity* (preprint 1999; journal publication 2001) defines causal states through predictive equivalence of histories and establishes the minimal predictive representation under its process assumptions.

- Paper: https://arxiv.org/abs/cond-mat/9907176
- Journal DOI: https://doi.org/10.1023/A:1010388907793

Zhang et al., *Learning Causal State Representations of Partially Observable Environments* (2019; revised 2021), describe causal states as the coarsest partition of action-observation histories for predicting future observations in partially observable environments. Their continuous approximation connects to bisimulation and value-function guarantees under stated Lipschitz assumptions.

- Paper: https://arxiv.org/abs/1906.10437

### 2.3 Predictive compression and task families

Dubois, Bloem-Reddy, Ullrich, and Maddison, *Lossy Compression for Lossless Prediction* (NeurIPS 2021), characterize the bit rate needed to preserve performance over families of downstream predictive tasks invariant under a declared set of transformations. Their Rate-Invariance result relates the required rate to a minimal task-relevant statistic and explicitly studies approximate predictive loss.

This establishes that task-relative predictive compression and predictive-rate guarantees are already studied. C03-1's query-relative framing is not, by itself, a new compression principle.

- Paper: https://arxiv.org/abs/2106.10800
- NeurIPS proceedings: https://proceedings.neurips.cc/paper/2021/hash/4f5c422f4d49a5a807eda27434231040-Abstract.html

### 2.4 Approximate decision sufficiency and rate-distortion

Walsh, *Support sufficiency as action-sufficient compression: a single-cycle rate-regret formulation* (arXiv preprint submitted 2026-05-28), defines the coarsest exact action-sufficient quotient by policy equivalence and formulates approximate compression using expected policy regret as a rate-distortion problem. It is relevant to claims that an experience representation should retain distinctions needed for future decisions rather than merely preserve immediate reward.

- Preprint: https://arxiv.org/abs/2606.09858

Rosas, *Adaptive state-action abstractions via rate-distortion* (arXiv preprint submitted 2026-06-04), combines state-action abstraction, rate-distortion, and bisimulation-based performance error certificates, including adaptive changes in abstraction granularity.

- Preprint: https://arxiv.org/abs/2606.06123

### 2.5 Provenance and lineage

Data provenance and lineage are mature topics independently of predictive-state theory. Leybovich and Shmueli, *ML Based Lineage in Databases* (2021), study multi-generation tuple lineage and compact approximate lineage representations. Their focus is database lineage rather than predictive sufficiency, but the work establishes that representing and compressing lineage is not itself new.

- Paper: https://arxiv.org/abs/2109.06339

Singh, Cobbe, and Norval, *Decision Provenance: Harnessing Data Flow for Accountable Systems* (IEEE Access, 2019), develop decision provenance as a way of exposing inputs, data flows, and downstream effects in algorithmic decision pipelines.

- DOI: https://doi.org/10.1109/ACCESS.2018.2887201
- Repository record: https://www.repository.cam.ac.uk/items/14c68264-4c52-41d9-bf37-1dccc966cdcb

These works do not establish the exact same pairing of a predictive state with a registered-lineage sidecar. However, the absence of an identical pairing is not sufficient to support a theorem-level novelty claim.

## 3. Formal overlap analysis

Let \(H\) be the history space, \(Q\) the declared query family, \(K_q(\cdot\mid h)\) the future-outcome law for query \(q\), and \(L(h)\) the registered lineage. Define the predictive profile

\[
S_Q(h)=\bigl(K_q(\cdot\mid h)\bigr)_{q\in Q}
\]

and the paired representation

\[
\Phi(h)=\bigl(S_Q(h),L(h)\bigr).
\]

The exact sidecar property is the direct product-coordinate fact: equality of paired representations implies equality of the predictive profile and equality of registered lineage. The predictive component's minimality has direct antecedents in predictive-state and causal-state theory. The pair refines that predictive quotient by the lineage coordinate; its preservation statement follows directly from equality in a product.

The approximate utility guarantee is also standard. With

\[
\operatorname{TV}(P,Q)=\sup_B|P(B)-Q(B)|,
\]

every measurable utility \(u\in[m,M]\) satisfies

\[
|\mathbb E_Pu-\mathbb E_Qu|
\leq(M-m)\operatorname{TV}(P,Q).
\]

The transformation-composition result follows from the triangle inequality for total variation and transitivity of exact lineage equality.

**Finding:** the current C03-1 package assembles (i) known predictive sufficiency/minimality, (ii) a standard total-variation decision-loss inequality, and (iii) an independent provenance coordinate. It does not currently prove a coupled rate lower bound, a nontrivial lineage/prediction trade-off, or an operational compression theorem beyond what follows from those components.

## 4. Novelty decision

**C03-1 is withdrawn as a novelty claim in its current form.** Its definitions, proofs, and verification fixtures remain valid at their declared scope and may be useful as RAIA's mathematical specification.

This assessment does **not** claim to have found a prior paper containing the identical sentence or notation for a predictive quotient paired with a lineage sidecar. It also does not claim that every possible interaction between provenance and prediction has been studied. The narrower conclusion is that the current statement does not identify a nontrivial theorem beyond established predictive sufficiency, history abstraction, standard total-variation control, and a direct product construction.

This is a targeted literature audit, not a proof of exhaustive coverage of all publications or unpublished manuscripts. The cited 2026 arXiv works are preprints; their publication status should be rechecked before any later publication or priority claim.

## 5. Stronger future research question — not a novelty claim

A potentially substantive follow-up is a **lineage-constrained sequential predictive rate-distortion problem with a changing query family**. The constraints must be coupled rather than merely concatenated.

A formal setup could contain:
- a history process \(H_t\);
- a time-indexed future-query family \(Q_t\);
- conditional future laws \(K_{q,t}(\cdot\mid H_t)\);
- an evolving registered-lineage state \(L_t\);
- a recursively updated compressed memory \(M_t=U_t(M_{t-1},X_t)\).

The research question is to characterize the minimum memory or communication rate among recursive representations that (i) recover \(L_t\) exactly and (ii) meet a declared predictive-distortion bound uniformly over \(q\in Q_t\), even as the query family changes with time. A genuinely useful theorem would need a nontrivial converse/lower bound or necessary-and-sufficient recursive-closure condition showing when the optimum is not just the product of an ordinary predictive state and a lineage field.

This direction is **open and novelty-unestablished**. Predictive rate-distortion, causal rate-distortion, recursive predictive states, and lossless side-information coding already exist; any eventual result must be compared against those theories before it is described as novel.

## 6. Conclusion

Phase 03's mathematical foundation remains intact. C03-1 as currently stated is not a supported novelty claim and is withdrawn as such. The possible sequential, lineage-constrained rate-distortion problem is recorded only as a future research question; no novelty is asserted for it.


## 7. Follow-on RQ03-1: direct prior art for recursive history quotients

A further close work was published one day before this assessment: Alessandro Maria Selvitella, *A contextual transducer Model of AI projects with persistent state*, **Discover Computing** 29, article 967, version of record published 2026-12-03.

- Publisher article: https://link.springer.com/article/10.1007/s10791-026-10905-4
- DOI: https://doi.org/10.1007/s10791-026-10905-4

The paper models persistent LLM applications as deterministic contextual transducers. It defines history behavioral equivalence by equality of future input-output behavior across all continuations; under a full context-separation assumption, the project context is the minimal sufficient quotient of histories. The article explicitly identifies Proposition 8 as the transducer analogue of Myhill–Nerode and Proposition 10 as a minimal predictive representation.

This directly overlaps the deterministic recursive-quotient component formalized in the RQ03-1 addendum. The RAIA construction marks the future behavior with an additional exact lineage output and uses query-law notation, but this is a direct marked-output augmentation of the same behavioral-equivalence construction. It does not establish theorem-level novelty.

The current RQ03-1 results are consequently retained as a correct specification and formalization. The remaining stochastic/operational problem—tight coding converse and achievability for recurrent encoders with changing queries and exact evolving provenance—remains open. No novelty claim is made for that unresolved problem.
