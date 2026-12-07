# Lean 4 formalization

This Lake project contains the formalization of mathematical claims in **Paper-A**.

## Toolchain

- Lean: **leanprover/lean4:v4.36.0**
- Mathlib: tag **v4.36.0**
- Project root: this directory

The project deliberately lives inside **math/Paper-A**. No repository-level Lake configuration is needed.

## Build

From this directory:

```sh
lake update
lake exe cache get
lake build
lake env lean AxiomAudit.lean
```

The first dependency resolution creates lake-manifest.json; commit the generated manifest here after the initial build so the transitive Mathlib dependencies are locked. The final command prints the axiom dependencies of the headline theorems.

## Formalized modules

| Module | Paper content |
|---|---|
| RAIA.State | Typed four-coordinate state, tagged events, deterministic transition signature, derivation hyperedges, and the rank-implies-acyclicity lemma |
| RAIA.Modularity | Modular state, exact single-coordinate replacement, pure-expression dependencies, and dependency-exclusion non-interference |
| RAIA.Bounds | Finite metric telescoping and the conditional contraction residual bound |
| RAIA.Provenance | Reachability, least forward-closed inspection closure, monotonicity, and idempotence |
| RAIA.Predictive | Query-relative predictive equivalence, its quotient, the coarseness property, and a separate lineage coordinate |
| RAIA.Transformations | Approximate semantic-error composition and exact lineage preservation across a finite chain |
| RAIA.POMDP | Finite transition and joint evidence kernels, positive-mass Bayesian update, and posterior nonnegativity/normalization |

## Fidelity and scope

The formalization follows the paper's conditional character. In particular:

- Product state is not treated as statistical independence or behavioral isolation.
- The non-interference theorem applies to the declared pure expression language, not to arbitrary neural networks.
- The fixed-point residual estimate assumes a fixed point is already supplied; the existence theorem has separate completeness and contraction requirements.
- Provenance closure is an inspection set, not an erase command or a proof of causal influence.
- Predictive sufficiency is relative to the declared query-law family. Registered lineage remains a separate coordinate and is not presumed complete.
- The POMDP update keeps observation and outcome as a joint evidence pair and is defined only for strictly positive evidence mass. The derivation of the conditional factorization from the paper's history-independence assumptions remains a separate semantic obligation.
- A semantic distance capped at one is explicit in the transformation-composition result; this matches the paper's event-supremum total-variation normalization.

The Dobrushin contraction and routing recurrence, feed-forward sensitivity, gradient remainder, finite-DAG residual propagation, bounded-utility inequality, and finite-alphabet rate-distortion/information identities remain to be formalized. They are not represented by placeholder theorems.

## Verification status

The files in this pass have not yet been compiled in a Lean environment. Do not treat them as kernel-verified until lake build succeeds and the AxiomAudit output has been inspected.
