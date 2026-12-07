/-!
# Metric bounds used by modularity and rebuilding results

The generic chain estimate is the triangle-inequality argument behind
finite-coordinate telescoping. The fixed-point estimate is stated
conditionally on an existing fixed point; existence is a separate theorem
with additional completeness assumptions.
-/

import Mathlib

set_option autoImplicit false

open scoped BigOperators

namespace RAIA

universe u

/-- A finite chain of metric steps is bounded by the sum of its step bounds. -/
theorem dist_le_sum_range
    {X : Type u} [PseudoMetricSpace X]
    (f : Nat → X) (c : Nat → ℝ) (n : Nat)
    (hStep : ∀ k, k < n → dist (f k) (f (k + 1)) ≤ c k) :
    dist (f 0) (f n) ≤ ∑ k ∈ Finset.range n, c k := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      have hPrevious : ∀ k, k < n →
          dist (f k) (f (k + 1)) ≤ c k := by
        intro k hk
        exact hStep k (Nat.lt_trans hk (Nat.lt_succ_self n))
      calc
        dist (f 0) (f (n + 1))
            ≤ dist (f 0) (f n) + dist (f n) (f (n + 1)) :=
              dist_triangle _ _ _
        _ ≤ (∑ k ∈ Finset.range n, c k) + c n :=
              add_le_add (ih hPrevious) (hStep n (Nat.lt_succ_self n))
        _ = ∑ k ∈ Finset.range (n + 1), c k := by
              rw [Finset.sum_range_succ]

/-- Residual-to-fixed-point estimate for a contraction, assuming the
fixed point already exists. -/
theorem fixed_point_residual_bound
    {X : Type u} [PseudoMetricSpace X]
    (F : X → X) (q residual : ℝ) (x fixedPoint : X)
    (hqNonnegative : 0 ≤ q)
    (hqLessThanOne : q < 1)
    (hContract : ∀ a b, dist (F a) (F b) ≤ q * dist a b)
    (hFixed : F fixedPoint = fixedPoint)
    (hResidual : dist x (F x) ≤ residual) :
    dist x fixedPoint ≤ residual / (1 - q) := by
  have hTriangle := dist_triangle x (F x) fixedPoint
  have hContractAt := hContract x fixedPoint
  rw [hFixed] at hContractAt
  have hEstimate :
      dist x fixedPoint ≤ residual + q * dist x fixedPoint := by
    calc
      dist x fixedPoint
          ≤ dist x (F x) + dist (F x) fixedPoint := hTriangle
      _ ≤ residual + q * dist x fixedPoint :=
          add_le_add hResidual hContractAt
  have hPositive : 0 < 1 - q := by
    linarith
  apply (le_div_iff₀ hPositive).2
  nlinarith [hEstimate, hqNonnegative]

end RAIA
