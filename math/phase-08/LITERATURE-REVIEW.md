# Phase 08 — Targeted Literature Review

**Review date:** 28 December 2026. This is a targeted, non-systematic review; no novelty or priority claim is made.

## Commutative replicated sets and tombstones

- Shapiro, Preguiça, Baquero, and Zawirski, *Conflict-Free Replicated Data Types*, SSS 2011, LNCS 6976, pp. 386–400. DOI: https://doi.org/10.1007/978-3-642-24550-3_29. It formalises state-based and operation-based CRDT conditions, including add/remove set behaviour and convergence under reordered updates.
- Shapiro et al., *A Comprehensive Study of Convergent and Commutative Replicated Data Types*, INRIA Research Report RR-7506, 2011. https://inria.hal.science/inria-00555588. The set examples include a two-phase set with a tombstone/removal set; an element cannot simply be re-added after removal.

This is substantial prior art for commutative update algebra, tombstones, and order-independent convergence. RAIA must not claim these properties in the abstract as novel.

## Machine unlearning and deletion

- Bourtoule et al., *Machine Unlearning*, IEEE Symposium on Security and Privacy, 2021. https://doi.org/10.1109/SP40001.2021.00019. SISA uses sharding, isolation, slicing, and aggregation to reduce deletion-related retraining cost.
- Thudi et al., *On the Necessity of Auditable Algorithmic Definitions for Machine Unlearning*, USENIX Security, 2022. https://www.usenix.org/conference/usenixsecurity22/presentation/thudi. Relevant to why an operator-level deletion record alone cannot establish semantic forgetting.

## Scope

The algebra is a RAIA-specific state specification with an append-only blocked-ID set. Its composition proof is a finite-set specialization of established semilattice/tombstone ideas. Its value is the explicit separation of artifact-membership confluence, slot-write conflicts, and semantic no-resurrection, the last of which depends on complete provenance and treatment assumptions. Prior art must be re-audited before publication.
