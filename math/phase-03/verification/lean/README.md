# Phase 03 Lean 4 verification

This module formalizes exact predictive equivalence and verifies that an exact deterministic encoding cannot merge histories distinguished by a declared future query. It also proves reflexivity, symmetry, and transitivity.

The formalization is independent of Mathlib: predictive values are abstract, so the result concerns the structural quotient property rather than measure theory. It does not formalize POMDP filtering or the total-variation expectation bound; those are stated and proved in the mathematical document, with finite exact-arithmetic regression checks in Python and SageMath.

Build from math/phase-00/verification/lean using the pinned Lean toolchain: lake build.
