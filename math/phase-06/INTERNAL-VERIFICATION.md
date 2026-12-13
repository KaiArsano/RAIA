# Phase 06 — Internal Verification Record

**Review type:** internal adversarial consistency check plus reproducible CI fixtures; not external peer review.

## Mathematical checks

1. Protected skills are a subset of retained skills, and the protected set must fit in the declared capacity.
2. Replacement is exactly one-for-one; candidate non-membership and victim membership are required for the cardinality identity.
3. Evicting an unprotected skill preserves the protected set. Evicting a protected skill is excluded by hypothesis.
4. The cardinality impossibility result applies only when every distinct skill requires its own slot; compression and shared representation are outside this counting model.
5. Cumulative drift is bounded by the sum of per-step absolute drift bounds. The quality of the theorem therefore depends on how each ε_t is established.
6. Record preservation and behavioral preservation are stated separately.
7. Aggregate gain/loss accounting requires a common utility scale and either additive components or explicit treatment of interaction terms.
8. Average regret is a normalization result only; no algorithmic regret rate is claimed.

## Formalization isolation

The Lean project is independent and imports Mathlib only. The Phase 05–06 workflow builds this project directly. It does not execute `lake build RAIA`, `lake build RAIA.Phase03_Formal`, or any command in `math/phase-00/verification/lean`.

## Limitations

No neural model, optimizer, stream, or actual memory manager is implemented or tested. There is no external independent verification and no novelty claim.
