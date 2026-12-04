# RQ03-2 — Narrow Novelty Audit for Recursive Predictive Compression and Exact Lineage

**Assessment date:** 2026-12-04  
**Repository:** `uzairjaved-prog/RAIA`  
**Branch:** `research/phase-03-experience-representation`  
**Decision:** **No novel theorem established. Phase 03 is complete as a mathematical-foundation phase, without a novel theorem contribution.**  
**Remaining open problem:** a nontrivial operational converse/achievability theorem for causal predictive compression with switching queries and exact evolving lineage.

## 1. Question audited

Can one prove a theorem that genuinely couples all three requirements?

1. A causal/recursive encoder compresses a predictive representation under a declared distortion or decision-loss criterion.
2. The decoder retains the registered provenance/lineage exactly, including append-only lineage increments.
3. The encoder's state can be updated online and remains sufficient when future query schedules switch among a declared family of queries.

A contribution must be more than pairing a known predictive statistic with a lineage field, restating a conditional rate-distortion identity, or applying deterministic transducer minimization.

## 2. Outcome

The targeted second search did **not** establish a theorem that is simultaneously new and operationally characterizes all three requirements. The existing Phase 03 results remain useful and valid under their stated assumptions, but their current proofs reduce to established constructions:

- Predictive minimality is the quotient of histories by equality of the declared future-query laws.
- Exact registered lineage is an additional output/coordinate. A product representation is a direct marked-statistic construction.
- The one-shot rate identity is conditional rate-distortion with one losslessly decoded component.
- The sequential lineage-innovation expression is a mutual-information chain-rule decomposition, not an operational coding theorem.
- The deterministic all-continuations quotient is a Myhill–Nerode-style behavioral minimization. The deterministic core is directly overlapped by Selvitella's contextual-transducer paper (see Section 4).

The new search therefore does not justify upgrading C03-1, RQ03-1-A/B/C/D, or the overall RQ03-1 question to a novelty claim.

## 3. A proposed switching-penalty claim is not valid as stated

A possible theorem sketch proposed a strictly positive switching surcharge whenever the query family has more than one member, with the surcharge vanishing only for a singleton query family. That condition is false without much stronger structural assumptions.

**Counterexample.** Let (X) be a uniform bit and let the two query operations be
[
q_0(X)=X,qquad q_1(X)=1-X.
]
The query identifier is known to the decoder when the query is issued. Store (Z=X) once. The decoder answers every query, and every finite schedule of arbitrary switches between (q_0) and (q_1), exactly from that same one-bit state. The minimum predictive storage is one bit for the singleton family ({q_0}) and remains one bit for ({q_0,q_1}). Thus the predictive switching surcharge is zero despite the query family having cardinality two.

An independent append-only lineage stream can be retained exactly in both cases; it does not create an additional *switching* surcharge in this example. Consequently, query-family cardinality alone cannot define a positive switching penalty. Any valid lower bound must depend on the joint source law, query functions, schedule information available to each party, update restrictions, distortion, and lineage semantics.

This is a counterexample to that candidate penalty criterion, **not** a new theorem about the general operational problem.

## 4. Closest additional prior art

### 4.1 Recursive predictive sufficiency

Peilin Wang, Feng Shiyang, Hongfu Gao, Cencheng Zhao, Di Yuan, Hui Chen, and Guiguang Ding, *What to Preserve in Recursive Computation: A Local Predictive Sufficiency Principle*, arXiv:2610.04303 (2026-10-03).

- Official record: https://arxiv.org/abs/2610.04303
- The paper's abstract and opening sections identify recursive predictive closure: preserving local predictive sufficiency at recursive interfaces controls discrepancy at the root.
- Status: arXiv preprint; abstract and relevant opening text inspected, not treated as peer-reviewed publication.
- Relevance: substantially narrows the room for a new result based only on predictive information surviving repeated compression and recursive updates. It does not, in the inspected material, provide the exact append-only lineage coupling asked here.

### 4.2 Predictive versus causal representation

Kejun Liu, *The Predictive-Causal Gap: An Impossibility Theorem and Large-Scale Neural Evidence*, arXiv:2605.05029 (2026-05-06).

- Official record and full text: https://arxiv.org/abs/2605.05029
- Status: arXiv preprint; Theorem 1 and its stated model assumptions inspected.
- Relevance: establishes that an optimal predictive representation need not align with a desired system/causal representation. Any RAIA theorem that treats predictive sufficiency as causal validity must impose an explicit system/environment boundary or other identification assumptions. This is a constraint on a future theorem, not direct prior art for exact lineage.

### 4.3 Receiver-constrained random-access separation

Milad Bafarassat, *Compressibility is not Feedback: A Random-access Gap in Causal Semantic Repair*, arXiv:2609.25020 (2026-08-09).

- Official record and full text: https://arxiv.org/abs/2609.25020
- Status: arXiv preprint; the problem formulation and random-access separation in Sections 1–3 inspected.
- Relevance: distinguishes source-side/oracle compressibility from what a receiver can actually recover using its available information. The paper uses classical random-access/Index structure as a counterexample engine. This is relevant when specifying who knows the future query schedule, but it does not prove the requested evolving-lineage theorem.

### 4.4 Deterministic contextual-transducer minimality

Alessandro Maria Selvitella, *A contextual transducer Model of AI projects with persistent state*, Discover Computing 29, article 967 (2026-12-03), DOI: 10.1007/s10791-026-10905-4.

- Publisher: https://link.springer.com/article/10.1007/s10791-026-10905-4
- Status: peer-reviewed journal article, version of record published 2026-12-03.
- Relevance: directly develops a deterministic contextual-transducer model and identifies history classes by equivalent future behavior as a minimal sufficient context. Its Myhill–Nerode-style result covers the deterministic continuation-quotient core of RQ03-1-D. Adding lineage as another marked output coordinate is not, by itself, a new theorem.

### 4.5 Earlier foundations

The prior-art record already documented in [LITERATURE-REVIEW.md](LITERATURE-REVIEW.md) and [NOVELTY-ASSESSMENT.md](NOVELTY-ASSESSMENT.md) remains relevant: predictive-state representations, causal states/epsilon-machines, task-relative predictive compression, conditional and nonanticipative rate-distortion, state abstraction, and provenance/lineage theory.

## 5. Search method and limits

A new Consensus Pro research thread was run specifically against the three-way operational coupling, including finite-alphabet, finite-query, finite-state causal-encoder, zero-delay reconstruction and exact append-only-lineage variants.

- Research thread: https://consensus.app/search/conduct-a-novelty-focused-mathematical-research-au/hsu95DrKSY67aGjWb54zLg/
- Reported retrieval: 53 records; 5 eligible and included.
- Its per-paper table labels the Liu and Bafarassat papers as full-text reads and the Wang, Nowicki, and Xie records as abstract-level reads. The agent's search trace was short, so this is a focused audit, not an exhaustive census of all literature.
- Relevant arXiv records were also opened directly; Selvitella was checked against the publisher's version of record.
- A search that fails to find an identical theorem does not prove that no such theorem exists. The conclusion is therefore "novelty not established", not "novelty impossible".

Two additional gray-literature records surfaced in the Consensus search (Nowicki, DOI 10.5281/zenodo.21938639; Xie, DOI 10.5281/zenodo.23849756). They were not used as decisive prior art: the surfaced material was abstract-level, and the Nowicki record itself states that its historical novelty is unresolved.

## 6. What a real new contribution would still need

The unresolved problem must first be specified operationally. At minimum, a new theorem would need to fix:

1. The source process and conditional law of predictive outputs and lineage increments.
2. Whether the query schedule is known to the encoder, decoder, both, or neither at encoding time.
3. The exact timing of state updates, query arrival, and reconstruction.
4. Whether lineage is an append-only set, ordered log, directed hypergraph, or another object, and what exact decoding means.
5. The rate measure (expected code length, mutual information, worst-case bits, or another explicit operational quantity).
6. The distortion criterion (per-query, worst-case over schedules, expected cumulative loss, or decision regret).

It would then need a converse and a matching or quantitatively close causal achievability result, with a lower bound that does not collapse to ordinary recursive predictive sufficiency, conditional/nonanticipative rate-distortion, transducer minimization, or a standard Index/random-access lower bound. A structural assumption must also rule out the counterexample in Section 3 for a stated reason.

No such result is proved here. The broader RQ03-1 operational question remains open.

## 7. Phase 03 completion decision against the written roadmap

The authoritative [Math-Plan.md](../../docs/Plan/Math-Plan.md) lists Phase 03's **Required result** as:

> A formal mathematical model of experience, its representation, persistence and transformation.

The sufficient-experience theorem is separately labelled a **Candidate novel result**. The roadmap's novelty standard requires a candidate to be compared with literature, proved correctly, and independently scrutinized before it is described as an actual contribution; it does not state that every individual phase must produce a novel theorem as a hard sub-phase acceptance condition.

The separate [research workflow](../../docs/Plan/Workflow.md) has a broader Phase I completion gate requiring definitions, assumptions, proofs, counterexample analysis, module consistency, and investigation of existing research to establish novelty. This report completes the Phase 03 novelty investigation with a negative disposition; it does **not** certify completion of all Phase I mathematical foundations or the full RAIA programme.

**Final Phase 03 disposition: COMPLETE AS A MATHEMATICAL-FOUNDATION DELIVERABLE; NO NOVEL THEOREM CLAIMED.** Its typed experience model, predictive-sufficiency formalism, persistence/transform contracts, written proofs, Lean structural formalization, exact Python/SageMath fixtures, reproducible figure, and negative novelty audit are retained. The open operational theorem is carried forward as future research, not hidden inside a completion claim.
