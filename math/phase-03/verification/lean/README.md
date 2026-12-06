# Phase 03 Lean 4 verification

This module constructs the predictive-equivalence setoid and its quotient representation. It proves that quotient-code equality is equivalent to equality of every declared future-query value, that the quotient is exact, and that any other exact deterministic encoding refines the quotient partition.

It also formalizes the product of the predictive quotient with an independent lineage coordinate and proves that equality of the pair preserves both predictive behavior and registered lineage. A generic persistence-codec contract specifies lossless reconstruction of every declared record field; a versioned experience-snapshot structure records the identity/version/evidence fields used by the mathematical model.

The formalization uses Lean's core quotient and equivalence machinery and does not depend on Mathlib. It does not formalize POMDP filtering, the measure-theoretic total-variation expectation inequality, or the approximate-transformation TV composition proof. Those are proved in the mathematical document and checked against finite exact-rational fixtures in Python and SageMath.

Build from math/phase-00/verification/lean using the pinned Lean toolchain: lake build.
