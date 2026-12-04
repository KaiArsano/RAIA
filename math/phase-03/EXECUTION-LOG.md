# Phase 03 — Execution Log

**Branch:** research/phase-03-experience-representation

## Research decisions

- Interpreted Phase 03 according to docs/Plan/Math-Plan.md: Mathematical Representation of Experience.
- Fixed episode indexing to avoid ambiguity among state, action, observation, and outcome times.
- Defined sufficiency relative to an explicit future-query class; no task-independent compression claim.
- Kept registered provenance separate from predictive content.
- Treated causal, procedural, and metacognitive records as distinct typed objects.
- Added a versioned persistence tuple, lossless codec criterion, and exact/approximate transformation contracts.
- Proved the additive TV error rule for composed approximate transformations, with exact lineage equality composing transitively.
- Expanded Lean to explicitly construct the predictive quotient and prove its exactness/refinement properties, lineage-sidecar preservation, and an abstract persistence round-trip contract.
- Strengthened Python and SageMath exact finite checks for quotient/refinement, invalid merges, lineage sidecars, persistence identity fields, bounded-utility inequalities, and TV triangle cases.
- Conducted a targeted literature audit of predictive-state minimality, causal-state history quotients, task-relative predictive compression, action-sufficient rate-distortion, and provenance/lineage work.
- Determined that C03-1 as stated combines established predictive minimality, a standard TV bound, and a direct lineage product. Its novelty claim is withdrawn; the mathematics remains valid.
- Recorded RQ03-1 (lineage-constrained sequential predictive rate-distortion with changing query families) as an open question only. No novelty is claimed for it.

## Mathematical audit

- Checked the exact quotient argument: the quotient by equality of all declared query laws is sufficient, and every exact deterministic encoding refines that equivalence partition.
- Checked the TV convention TV(P,Q)=sup_B |P(B)-Q(B)| and bounded-utility constant (M-m)TV(P,Q).
- Checked the composition bound by the triangle inequality under a fixed query class and common outcome spaces.
- Checked the POMDP belief statement is conditional on the known model and declared decision criterion.
- Checked the provenance sidecar preserves registered identifiers only and does not establish real-world capture completeness.
- Checked equal immediate expected reward does not guarantee equal future outcome laws.
- Checked persistence is stated as a round-trip condition over declared identity/evidence/lineage fields.
- Checked the C03-1 sidecar argument is a direct product-coordinate property, not an additional predictive minimality theorem.

## Verification record

The Phase 03 exact-rational Python/SageMath fixtures and Lean 4 formalization passed the recorded CI runs in INDEPENDENT-VERIFICATION.md. The final novelty/status documentation changes are also subjected to fresh branch-head CI.

## Research integrity

Lean formalizes quotient structure, exact refinement, sidecar coordinates, and a generic persistence-codec contract. It does not formalize POMDP filtering, the general measure-theoretic TV expectation inequality, or the TV-composition proof. Python and SageMath provide exact finite regression checks, not universal proofs.

No claim is made that C03-1 is novel. RQ03-1 is only a future research question.


## RQ03-1 follow-on investigation

- Commissioned a cross-literature synthesis through Consensus and checked the strongest related arXiv papers, including full text for predictive-state, continuation-memory, and sequential KV-cache results.
- Rejected a proposed additive rate formula: \(L\perp F\mid S\) is automatic when \(S=P(F\mid H)\) and \(L\) is a function of history, but it does not imply \(S\perp L\). The finite counterexample \(S=L=F\sim\mathrm{Bernoulli}(1/2)\) has one bit of joint state, not two.
- Proved the minimal exact marked statistic \((S,L)\), a one-shot conditional rate-distortion identity \(H(L)+R_{S\mid L}(D)\), and a causal lineage-innovation chain-rule identity for cumulative lineage.
- Added a full-future query-switching counterexample, explaining why a statistic sufficient only for the current query subset may fail after a permitted query change.
- Added Lean structural proof, Python exact-rational finite checks, SageMath checks, and CI jobs for these artifacts.
- Novelty conclusion: the restricted identities are established-mathematics specializations; no genuinely new coupled operational converse/achievability theorem has been proved. The full recurrent-encoder/query-switching/evolving-provenance problem remains open.
- See [RQ03-1-RESEARCH-NOTE.md](RQ03-1-RESEARCH-NOTE.md) and [CONSENSUS-RQ03-1-RESEARCH.md](CONSENSUS-RQ03-1-RESEARCH.md).

- Added a continuation-closed marked-history equivalence: histories are identified only if all permitted future input continuations preserve every future query-response law and the exact lineage output.
- Proved that this equivalence is right-invariant under appending the same next input, so the quotient has a well-defined deterministic update; any exact encoder preserving all future marked behavior refines it. Formalized the relation, quotient, update, and minimality in Lean.
- Discovered direct prior art published 2026-12-03: Selvitella, *A contextual transducer Model of AI projects with persistent state*, Discover Computing 29, article 967, DOI 10.1007/s10791-026-10905-4. Its history behavioral quotient, minimal context, and explicit Myhill–Nerode analogy directly cover the deterministic recursive quotient core. The RAIA result remains a useful marked-output specification, not a novel theorem.
- Updated the novelty disposition accordingly: no novel claim is made for the continuation quotient or its direct lineage-coordinate augmentation. The general stochastic operational rate-distortion theorem remains open.