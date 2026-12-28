import Mathlib

namespace RAIA.Phase07

noncomputable section

variable {Ω : Type*} [Fintype Ω] [DecidableEq Ω]

def IsProbabilityLaw (p : Ω → ℝ) : Prop :=
  (∀ x, 0 ≤ p x) ∧ (∑ x, p x = 1)

def totalVariation (p q : Ω → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∑ x, |p x - q x|

def ExactUnlearning (clean post : Ω → ℝ) : Prop :=
  IsProbabilityLaw clean ∧ IsProbabilityLaw post ∧ post = clean

def ApproxUnlearning (ε : ℝ) (clean post : Ω → ℝ) : Prop :=
  0 ≤ ε ∧ ε ≤ 1 ∧ IsProbabilityLaw clean ∧
    IsProbabilityLaw post ∧ totalVariation clean post ≤ ε

theorem exact_unlearning_is_approx (clean post : Ω → ℝ)
    (h : ExactUnlearning clean post) :
    ApproxUnlearning 0 clean post := by
  rcases h with ⟨hclean, hpost, hEq⟩
  subst post
  refine ⟨by norm_num, by norm_num, hclean, hclean, ?_⟩
  simp [totalVariation]

theorem total_variation_nonnegative (p q : Ω → ℝ) :
    0 ≤ totalVariation p q := by
  unfold totalVariation
  apply mul_nonneg
  · norm_num
  · exact Finset.sum_nonneg (fun x _ => abs_nonneg (p x - q x))

end RAIA.Phase07
