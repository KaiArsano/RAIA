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

The dedicated workflow builds the central RAIA library using the repository's pinned Lean/Mathlib versions. The final status is determined by the workflow run attached to the exact branch head, not by this source file alone.
