# Lean 4 formalization

This Lake project contains formal developments for the mathematical claims in Paper-A.

## Toolchain

- Lean: **leanprover/lean4:v4.36.0**
- Mathlib: **v4.36.0**, pinned to commit **fc4f59e577feb1a4956671bc04ac18aaaf8cd842**
- Project root: this directory

All project configuration and Lean source files are contained in **math/Paper-A**.

## Build and axiom audit

From this directory:

```sh
lake exe cache get
lake build
lake env lean AxiomAudit.lean
```

The final command prints the axiom dependencies of the principal declarations. A successful build and reviewed axiom output are required before treating the formalization as verified.

## Module coverage

| Module | Formal content |
|---|---|
| RAIA.State | Four-coordinate state, tagged event alternatives, deterministic transition signature, finite-input derivation hyperedges, dependency paths, rank-implies-acyclicity |
| RAIA.Modularity | Single-coordinate replacement, pure expression dependencies, non-interference for the declared expression language |
| RAIA.Bounds | Finite metric telescoping and residual-to-fixed-point contraction bound |
| RAIA.Provenance | Reachability, least forward-closed inspection closure, monotonicity, idempotence |
| RAIA.Predictive | Query-relative predictive equivalence, exact quotient sufficiency, coarseness, separate lineage retention |
| RAIA.Transformations | Per-step semantic error accumulation and exact lineage preservation |
| RAIA.POMDP | Finite transition/evidence kernels, joint observation-outcome update, posterior nonnegativity/normalization |
| RAIA.Stability | Dobrushin-style one-step contraction premise and finite-horizon perturbation recurrence |
| RAIA.NetworkSensitivity | Feed-forward composition of layer-wise Lipschitz bounds and explicit quadratic smoothness remainder |
| RAIA.DAGResiduals | Topological-order residual recurrence comparison and strict-rank acyclicity |
| RAIA.TotalVariation | Finite-alphabet positive/negative variation masses and the normalized-utility inequality |
| RAIA.InformationTheory | Conditional rate-distortion variational specification, zero-distortion exactness premise, sequential conditional-information chain rule |

## Formalization boundaries

The formalization follows the paper's conditional character:

- A product state does not imply statistical independence or behavioral isolation.
- Non-interference applies to the explicitly declared pure expression language, not arbitrary neural-network execution.
- The fixed-point residual estimate assumes an existing fixed point; existence requires additional completeness assumptions.
- Provenance closure is an inspection/reachability set, not an erase command or proof of causal influence.
- Predictive sufficiency is relative to the declared query-law family. Registered lineage is separate and not presumed complete.
- The POMDP module formalizes finite normalized kernels and Bayes' update for positive evidence. Deriving conditional factorization from history-independence assumptions remains a separate premise.
- Routing stability assumes a Dobrushin contraction coefficient; it proves propagation of the one-step bound, not the coefficient estimate for an arbitrary kernel.
- Network sensitivity composes layer-wise Lipschitz constants. The quadratic Taylor remainder is stated as an explicit smoothness predicate; deriving it from differentiability and a Lipschitz gradient is a separate analytic proof obligation.
- DAG propagation uses a natural-number topological order and an explicit majorant recurrence.
- Total variation is represented by positive/negative discrepancy masses; under equal total mass they coincide. The utility theorem assumes normalized utility in [0,1].
- The information-theory module formalizes the variational form and sequential identity from explicit conditional-information premises. It does not derive Shannon entropy or mutual information from raw probability kernels in that module. Zero-distortion exactness is an explicit premise about the finite channel family.

These boundaries are intentional: no theorem is claimed to follow from hypotheses that have not themselves been formalized.

## Verification status

Do not treat this project as kernel-verified until the pinned Lean toolchain builds successfully and AxiomAudit.lean has been inspected.
