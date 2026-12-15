# Phase 04 — Lean 4 Machine-Verification Scope

**Toolchain:** Lean 4 v4.36.0  
**Mathlib:** v4.36.0 (the central RAIA library pin)  
**Module:** RAIA.Phase04

## Formalised statements

The Lean source formalises a finite binary SCM pair:

- latent variable \(U\sim\operatorname{Bernoulli}(1/2)\);
- observed action \(A=U\);
- Model 1 outcome \(Y=A\);
- Model 2 outcome \(Y=U\).

It proves that the observed pair \((A,Y)\) is equal in both models for every \(U\), while their finite-population intervention effects are respectively 1 and 0.

It also proves that equal observational likelihoods leave the posterior odds between two candidate models equal to their prior odds.

Finally, it proves the algebraic per-unit Horvitz–Thompson expectation identity

\[
p\frac{y_1}{p}+(1-p)\frac{-y_0}{1-p}=y_1-y_0
\]

for \(p\ne0\) and \(p\ne1\).

## Explicit exclusions

The module does **not** formalise:
- the general observational adjustment theorem;
- Hoeffding's inequality or its application to the estimator;
- the Bonferroni family-wise probability bound;
- graph correctness or completeness;
- a probability distribution over arbitrary SCMs.

Those results are supplied as paper proofs or finite exact checks only. A Lean declaration for a helper identity is not evidence that the entire Phase 04 theory is machine-checked.

## Build

The dedicated Phase 04 workflow builds the target `RAIA.Phase04` under the repository's pinned Lean/Mathlib versions. It does not import or build `RAIA.Phase03_Formal`; that separate module currently has compilation failures and is tracked as a Phase 03 repository issue. The Phase 04 module build passed on source head `4dd9ac333e87cf00a19b2f6269142f32e40abb93` in [PR run 48827825599](https://github.com/uzairjaved-prog/RAIA/actions/runs/48827825599) and [push run 48827812064](https://github.com/uzairjaved-prog/RAIA/actions/runs/48827812064). The entire RAIA Phase 00–04 Lean library is not currently passing because of the separate Phase 03 module failure.


## Extension declarations

The extension branch adds:
- covered_confidence_set_positive_decision;
- covered_confidence_set_negative_decision.

These declarations prove threshold soundness when the true model belongs to a finite model set and every member satisfies the corresponding strict threshold inequality. They do not prove method-of-types coverage, sequential martingale concentration, or the validity of the assumptions used to construct a model set. The method-of-types and predictable-randomization confidence-sequence proofs remain paper proofs.


## CI result for the extension declarations

The [Phase 04 verification run 49302692117](https://github.com/KaiArsano/RAIA/actions/runs/49302692117) completed successfully on source commit \`17ed3455d218b4cddd81e89deeeeddabdf1c9d08\`. The explicit Phase 04 Lean module build passed, including the covered-confidence-set positive and negative decision-soundness declarations. The statistical coverage and martingale concentration proofs remain paper proofs, not Lean declarations.


## Advanced extension declarations

The completed extension source also contains:

- `MomentRegion`: a proposition describing membership in a finite pre-registered moment region.
- `moment_region_respects_observational_equivalence`: if two models have equal values for every pre-registered test function and one model satisfies the moment region, then the other does too.
- `identified_effect_inside_outer_interval`: if a true model is in a confidence region and all members' estimands lie in a stated interval, the true estimand lies in that interval.

These are set-theoretic consequences conditional on moment equality and confidence-region membership. They do not formalize Hoeffding's inequality, the method-of-types bound, contamination calibration, the superpopulation martingale theorem, or simultaneous statistical coverage.


## Final Phase 04 isolated build — 15 December 2026

The current Phase 04 module compiled successfully in workflow [49525336708](https://github.com/KaiArsano/RAIA/actions/runs/49525336708), job 152475302926, at code snapshot 435c83d6f66e9ccbc7bbf63de1858fecec1d667b. The job installed the pinned Lean 4 toolchain, resolved Lake dependencies, downloaded the pinned Mathlib cache, and completed the explicit Phase 04 module build.

The same workflow's Python causal checks (job 152475302780) and SageMath exact-rational checks (job 152475302487) also passed. These checks do not turn the paper-level Hoeffding, method-of-types, martingale, sensitivity-calibration or countable-union-bound arguments into Lean proofs.
