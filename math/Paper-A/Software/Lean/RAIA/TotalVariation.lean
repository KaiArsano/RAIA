/-!
# Finite total variation and bounded utility

For finite alphabets, total variation is represented by the larger of
positive and negative discrepancy mass. For probability distributions
(those with equal total mass), these two masses coincide. The utility
bound is proved for utilities normalized to the interval [0,1].
-/

import Mathlib

set_option autoImplicit false

open scoped BigOperators

namespace RAIA

universe u

variable {Alphabet : Type u} [Fintype Alphabet] [DecidableEq Alphabet]

/-- Positive discrepancy mass of two finite distributions. -/
def positiveVariation (p q : Alphabet → ℝ) : ℝ :=
  ∑ x : Alphabet, max (p x - q x) 0

/-- Negative discrepancy mass of two finite distributions. -/
def negativeVariation (p q : Alphabet → ℝ) : ℝ :=
  ∑ x : Alphabet, max (q x - p x) 0

/-- Total variation, defined as the maximum of one-sided discrepancy
masses. For equal-total-mass distributions the two masses are equal. -/
def finiteTotalVariation (p q : Alphabet → ℝ) : ℝ :=
  max (positiveVariation p q) (negativeVariation p q)

/-- Difference of expectations of a utility function. -/
def expectationDifference (p q utility : Alphabet → ℝ) : ℝ :=
  ∑ x : Alphabet, (p x - q x) * utility x

/-- With equal total mass, positive and negative discrepancy masses agree. -/
theorem positiveVariation_eq_negative_of_equal_mass
    (p q : Alphabet → ℝ)
    (hMass : (∑ x : Alphabet, p x) = ∑ x : Alphabet, q x) :
    positiveVariation p q = negativeVariation p q := by
  have hPoint : ∀ x : Alphabet,
      max (p x - q x) 0 - max (q x - p x) 0 = p x - q x := by
    intro x
    by_cases h : 0 ≤ p x - q x
    · simp [max_eq_left h]
    · have h' : p x - q x ≤ 0 := le_of_not_ge h
      simp [max_eq_right h']
      linarith
  have hSum :
      positiveVariation p q - negativeVariation p q =
        (∑ x : Alphabet, p x) - ∑ x : Alphabet, q x := by
    unfold positiveVariation negativeVariation
    rw [← Finset.sum_sub_distrib]
    calc
      (∑ x : Alphabet,
          (max (p x - q x) 0 - max (q x - p x) 0))
          = ∑ x : Alphabet, (p x - q x) := by
            apply Finset.sum_congr rfl
            intro x hx
            exact hPoint x
      _ = (∑ x : Alphabet, p x) - ∑ x : Alphabet, q x := by
        rw [Finset.sum_sub_distrib]
  rw [hMass] at hSum
  have hZero : positiveVariation p q - negativeVariation p q = 0 := by
    simpa using hSum
  exact sub_eq_zero.mp hZero

/-- For equal-mass distributions, total variation equals either
one-sided discrepancy mass. -/
theorem finiteTotalVariation_eq_positive_of_equal_mass
    (p q : Alphabet → ℝ)
    (hMass : (∑ x : Alphabet, p x) = ∑ x : Alphabet, q x) :
    finiteTotalVariation p q = positiveVariation p q := by
  unfold finiteTotalVariation
  rw [positiveVariation_eq_negative_of_equal_mass p q hMass]
  exact max_self _

/-- The signed expectation discrepancy is bounded above by positive
variation for utilities in [0,1]. -/
theorem expectationDifference_le_positiveVariation
    (p q utility : Alphabet → ℝ)
    (hUtilityNonnegative : ∀ x, 0 ≤ utility x)
    (hUtilityAtMostOne : ∀ x, utility x ≤ 1) :
    expectationDifference p q utility ≤ positiveVariation p q := by
  unfold expectationDifference positiveVariation
  apply Finset.sum_le_sum
  intro x hx
  by_cases h : 0 ≤ p x - q x
  · rw [max_eq_left h]
    nlinarith [
      mul_nonneg h (sub_nonneg.mpr (hUtilityAtMostOne x))]
  · rw [max_eq_right (le_of_not_ge h)]
    exact mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge h)
      (hUtilityNonnegative x)

/-- The absolute change in expected normalized utility is bounded by
finite total variation. -/
theorem abs_expectationDifference_le_totalVariation
    (p q utility : Alphabet → ℝ)
    (hUtilityNonnegative : ∀ x, 0 ≤ utility x)
    (hUtilityAtMostOne : ∀ x, utility x ≤ 1) :
    |expectationDifference p q utility| ≤ finiteTotalVariation p q := by
  have hUpper :
      expectationDifference p q utility ≤ positiveVariation p q :=
    expectationDifference_le_positiveVariation p q utility
      hUtilityNonnegative hUtilityAtMostOne
  have hSwapped :
      expectationDifference q p utility ≤ positiveVariation q p :=
    expectationDifference_le_positiveVariation q p utility
      hUtilityNonnegative hUtilityAtMostOne
  have hSwap :
      expectationDifference p q utility =
        - expectationDifference q p utility := by
    simp [expectationDifference, ← Finset.sum_neg_distrib, sub_eq_add_neg,
      add_comm]
  have hLower :
      - expectationDifference p q utility ≤ negativeVariation p q := by
    rw [hSwap]
    simpa [positiveVariation, negativeVariation] using hSwapped
  unfold finiteTotalVariation
  apply abs_le.mpr
  constructor
  · exact neg_le_of_le (hLower.trans (le_max_right _ _))
  · exact hUpper.trans (le_max_left _ _)

/-- Under equal total mass, the utility bound is stated with the usual
one-sided total-variation mass. -/
theorem abs_expectationDifference_le_positiveVariation
    (p q utility : Alphabet → ℝ)
    (hMass : (∑ x : Alphabet, p x) = ∑ x : Alphabet, q x)
    (hUtilityNonnegative : ∀ x, 0 ≤ utility x)
    (hUtilityAtMostOne : ∀ x, utility x ≤ 1) :
    |expectationDifference p q utility| ≤ positiveVariation p q := by
  rw [← finiteTotalVariation_eq_positive_of_equal_mass p q hMass]
  exact abs_expectationDifference_le_totalVariation p q utility
    hUtilityNonnegative hUtilityAtMostOne

end RAIA
