# Phase 04 — Independent Verification Record

**Status:** Verification plan and mathematical audit record opened. This document will be updated only with checks actually executed against the final source head.

## 1. Independent mathematical checks

The foundations contain three logically separate arguments:

1. **Identification:** the adjustment formula follows from iterated expectation, conditional exchangeability, consistency, and positivity.
2. **Non-identifiability:** two finite SCMs have identical observational laws but different intervention effects; the corollary on impossibility follows because the induced sampling distributions coincide.
3. **Randomized confidence:** the Horvitz–Thompson score is unbiased under the declared randomisation design; Hoeffding supplies the one-sided tail bound; a union bound supplies family-wise error control.

The assumptions are not interchangeable. In particular:
- the randomized finite-population theorem does not require an adjustment graph;
- the observational adjustment formula does require exchangeability and positivity;
- a confidence interval does not test or prove that the causal graph is correct;
- an episode-level counterfactual effect is not identified merely because a population ATE is estimated.

## 2. Exact finite fixtures

The Python and SageMath programs independently use exact rational arithmetic to check:
- observational equivalence of the two non-identifiable SCMs;
- the difference between their intervention effects;
- the confounded observational risk difference \(3/5\) with true causal effect zero;
- the zero contrast after adjustment by \(X\);
- design unbiasedness of the Horvitz–Thompson score for a rational collection of assignment probabilities;
- exact enumeration of all treatment assignments in a small finite population;
- the uniform range-width calculation used by the Hoeffding argument;
- the arithmetic of preallocated family-wise error budgets.

These fixtures verify finite identities and worked examples. An independent local exact-arithmetic harness also passed the same core constructions and all 16 assignment configurations for the four-unit fixture. The repository's Python workflow job has now passed on head c6bfe050d3c30363e9877af5c7194cd2631931e1. These checks do not prove Hoeffding's inequality, causal graph correctness, or any universal result.

## 3. Lean 4 scope

The Lean module formalises:
- the exact equality of the observed data pairs in the two constructed SCMs;
- the different finite-population average effects under intervention;
- the algebraic per-unit Horvitz–Thompson expectation identity.

It does not formalise the general measure-theoretic g-formula or Hoeffding's inequality. Those are paper proofs with explicit assumptions. The final CI must build the complete Phase 00–04 Lean library at the final commit.

## 4. Tool and CI evidence

A successful local run is recorded only for tools actually available. If Lean or SageMath are unavailable locally, the report must say so and use the repository's pinned GitHub Actions workflows as the machine-verification route. A cancelled, stale, or different-head workflow is not evidence for the final commit.

**Current-head CI status:** Python exact-rational job passed on c6bfe050d3c30363e9877af5c7194cd2631931e1. SageMath and Lean 4 jobs were still running when this record was updated. The matching run is https://github.com/uzairjaved-prog/RAIA/actions/runs/48822581363. This is not yet a complete CI pass.

## 5. Acceptance boundary

This verification record does not claim external peer review, novel theorem status, real-world causal validity, graph completeness, causal discovery, or production memory validation. Independent verification is complete only after the proofs, exact fixtures, workflow results, and source revisions are checked together.
