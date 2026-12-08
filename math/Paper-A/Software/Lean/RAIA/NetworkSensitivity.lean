/-!
# Feed-forward sensitivity and smoothness remainders

The feed-forward theorem composes layer-wise Lipschitz estimates. The
smoothness predicate records the quadratic Taylor remainder used by the
paper. Deriving this predicate from differentiability and a Lipschitz
gradient is a separate analytic obligation.
-/

import Mathlib

set_option autoImplicit false

open scoped BigOperators

namespace RAIA

universe u

/-- Apply the first n layers in chronological order. -/
def applyLayers {X : Type u} :
    Nat → (Nat → X → X) → X → X
  | 0, _, value => value
  | n + 1, layer, value => layer n (applyLayers n layer value)

/-- The Lipschitz constant of a feed-forward composition is bounded by
the product of the individual layer constants. -/
theorem applyLayers_lipschitz
    {X : Type u} [PseudoMetricSpace X]
    (layer : Nat → X → X) (constant : Nat → ℝ)
    (hConstant : ∀ i, 0 ≤ constant i)
    (hLayer : ∀ i left right,
      dist (layer i left) (layer i right) ≤
        constant i * dist left right) :
    ∀ n left right,
      dist (applyLayers n layer left) (applyLayers n layer right) ≤
        (∏ i ∈ Finset.range n, constant i) * dist left right := by
  intro n
  induction n with
  | zero =>
      intro left right
      simp [applyLayers]
  | succ n ih =>
      intro left right
      change dist (layer n (applyLayers n layer left))
        (layer n (applyLayers n layer right)) ≤
        (∏ i ∈ Finset.range (n + 1), constant i) * dist left right
      calc
        dist (layer n (applyLayers n layer left))
            (layer n (applyLayers n layer right))
            ≤ constant n *
                dist (applyLayers n layer left)
                  (applyLayers n layer right) := hLayer n _ _
        _ ≤ constant n *
            ((∏ i ∈ Finset.range n, constant i) * dist left right) :=
              mul_le_mul_of_nonneg_left (ih left right) (hConstant n)
        _ = (∏ i ∈ Finset.range (n + 1), constant i) *
              dist left right := by
                rw [Finset.prod_range_succ]
                ring

/-- A one-dimensional L-smoothness remainder condition. -/
def QuadraticRemainderBound
    (f derivative : ℝ → ℝ) (L : ℝ) : Prop :=
  0 ≤ L ∧
    ∀ x step,
      |f (x + step) - f x - derivative x * step| ≤
        (L / 2) * step ^ 2

/-- The declared smoothness condition bounds each first-order remainder. -/
theorem smoothness_remainder_bound
    (f derivative : ℝ → ℝ) (L x step : ℝ)
    (hSmooth : QuadraticRemainderBound f derivative L) :
    |f (x + step) - f x - derivative x * step| ≤
      (L / 2) * step ^ 2 :=
  hSmooth.2 x step

/-- The sum of absolute first-order remainders is bounded by the sum of
their quadratic smoothness bounds. -/
theorem sum_smoothness_remainders
    (f derivative point step L : Nat → ℝ)
    (hSmooth : ∀ i,
      QuadraticRemainderBound (fun x => f i * x) (fun _ => derivative i) (L i))
    (n : Nat) :
    |∑ i ∈ Finset.range n,
      (f i * (point i + step i) - f i * point i -
        derivative i * step i)| ≤
      ∑ i ∈ Finset.range n, (L i / 2) * (step i) ^ 2 := by
  calc
    |∑ i ∈ Finset.range n,
        (f i * (point i + step i) - f i * point i -
          derivative i * step i)|
        ≤ ∑ i ∈ Finset.range n,
            |f i * (point i + step i) - f i * point i -
              derivative i * step i| :=
          Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ Finset.range n, (L i / 2) * (step i) ^ 2 :=
      Finset.sum_le_sum (by
        intro i hi
        have h := (hSmooth i).2 (point i) (step i)
        simpa [mul_add, mul_comm, mul_left_comm, mul_assoc] using h)

end RAIA
