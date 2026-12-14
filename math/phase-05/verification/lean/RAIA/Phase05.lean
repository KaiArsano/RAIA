import Mathlib

namespace RAIA.Phase05

/-- The Bellman residual inequality for a uniform fixed-policy value gap. -/
theorem bellman_gap_bound
    (γ rewardError transitionError rewardSpan gap : ℝ)
    (hγ1 : γ < 1)
    (hResidual : gap ≤ rewardError + γ * (rewardSpan / (1 - γ)) * transitionError + γ * gap) :
    gap ≤ rewardError / (1 - γ) + γ * rewardSpan * transitionError / (1 - γ) ^ 2 := by
  have hden : 0 < 1 - γ := by linarith
  have hcontract :
      (1 - γ) * gap ≤ rewardError + γ * (rewardSpan / (1 - γ)) * transitionError := by
    calc
      (1 - γ) * gap = gap - γ * gap := by ring
      _ ≤ rewardError + γ * (rewardSpan / (1 - γ)) * transitionError := by linarith
  have hscaled :
      (1 - γ) ^ 2 * gap ≤ rewardError * (1 - γ) + γ * rewardSpan * transitionError := by
    calc
      (1 - γ) ^ 2 * gap = (1 - γ) * ((1 - γ) * gap) := by ring
      _ ≤ (1 - γ) * (rewardError + γ * (rewardSpan / (1 - γ)) * transitionError) :=
        mul_le_mul_of_nonneg_left hcontract (le_of_lt hden)
      _ = rewardError * (1 - γ) + γ * rewardSpan * transitionError := by
        field_simp [ne_of_gt hden]
  have hden2 : 0 < (1 - γ) ^ 2 := sq_pos_of_pos hden
  have hquot :
      (rewardError * (1 - γ) + γ * rewardSpan * transitionError) / (1 - γ) ^ 2 =
        rewardError / (1 - γ) + γ * rewardSpan * transitionError / (1 - γ) ^ 2 := by
    field_simp [ne_of_gt hden]
  rw [← hquot]
  exact (le_div_iff₀ hden2).2 (by simpa [mul_comm] using hscaled)

/-- A source evaluation interval and two-policy shift bound induce a target interval. -/
theorem target_gain_interval
    (estimatedSourceGain sourceGain targetGain evaluationError shiftRadius : ℝ)
    (hSource : |sourceGain - estimatedSourceGain| ≤ evaluationError)
    (hShift : |targetGain - sourceGain| ≤ 2 * shiftRadius) :
    estimatedSourceGain - evaluationError - 2 * shiftRadius ≤ targetGain ∧
      targetGain ≤ estimatedSourceGain + evaluationError + 2 * shiftRadius := by
  have hs := abs_le.mp hSource
  have ht := abs_le.mp hShift
  constructor <;> linarith

/-- A strictly positive lower endpoint certifies positive target-task advantage. -/
theorem positive_transfer_certified
    (estimatedSourceGain sourceGain targetGain evaluationError shiftRadius : ℝ)
    (hSource : |sourceGain - estimatedSourceGain| ≤ evaluationError)
    (hShift : |targetGain - sourceGain| ≤ 2 * shiftRadius)
    (hLower : 0 < estimatedSourceGain - evaluationError - 2 * shiftRadius) :
    0 < targetGain := by
  have h := (target_gain_interval estimatedSourceGain sourceGain targetGain evaluationError shiftRadius hSource hShift).1
  linarith

/-- A strictly negative upper endpoint certifies negative target-task advantage. -/
theorem negative_transfer_certified
    (estimatedSourceGain sourceGain targetGain evaluationError shiftRadius : ℝ)
    (hSource : |sourceGain - estimatedSourceGain| ≤ evaluationError)
    (hShift : |targetGain - sourceGain| ≤ 2 * shiftRadius)
    (hUpper : estimatedSourceGain + evaluationError + 2 * shiftRadius < 0) :
    targetGain < 0 := by
  have h := (target_gain_interval estimatedSourceGain sourceGain targetGain evaluationError shiftRadius hSource hShift).2
  linarith

/-- A guard partition selects one applicable skill for each state in its domain. -/
structure SkillPartition (State Skill : Type) where
  guard : Skill → State → Prop
  selector : State → Skill
  covers : ∀ s, guard (selector s) s
  unique : ∀ s i j, guard i s → guard j s → i = j

/-- Route each state to the policy selected by its unique guard. -/
def composeSkillPolicies {State Skill Action : Type}
    (partition : SkillPartition State Skill)
    (policies : Skill → State → Action) : State → Action :=
  fun s => policies (partition.selector s) s

/-- The routed policy uses a skill whose guard contains the current state. -/
theorem composed_skill_is_guarded {State Skill : Type}
    (partition : SkillPartition State Skill) (s : State) :
    partition.guard (partition.selector s) s :=
  partition.covers s

/-- A scalar value cannot lie in two strictly separated evidence intervals. -/
structure EvidenceInterval where
  lower : ℝ
  upper : ℝ
  ordered : lower ≤ upper

def Contains (interval : EvidenceInterval) (value : ℝ) : Prop :=
  interval.lower ≤ value ∧ value ≤ interval.upper

theorem disjoint_intervals_have_no_common_value
    (left right : EvidenceInterval)
    (hSeparated : left.upper < right.lower) :
    ∀ value, ¬ (Contains left value ∧ Contains right value) := by
  intro value h
  rcases h with ⟨hLeft, hRight⟩
  exact (not_le_of_gt hSeparated) (le_trans hRight.1 hLeft.2)


/-- Semi-MDP Bellman residual consequence. rewardTVBound already includes
    the value-range factor multiplying the kernel TV discrepancy. -/
theorem semi_mdp_gap_bound
    (γ rewardError rewardTVBound gap : ℝ)
    (hγ1 : γ < 1)
    (hResidual : gap ≤ rewardError + rewardTVBound + γ * gap) :
    gap ≤ rewardError / (1 - γ) + rewardTVBound / (1 - γ) := by
  have hden : 0 < 1 - γ := by linarith
  have hcontract : (1 - γ) * gap ≤ rewardError + rewardTVBound := by
    calc
      (1 - γ) * gap = gap - γ * gap := by ring
      _ ≤ rewardError + rewardTVBound := by linarith
  have hdiv : gap ≤ (rewardError + rewardTVBound) / (1 - γ) :=
    (le_div_iff₀ hden).2 (by simpa [mul_comm] using hcontract)
  have hsplit :
      (rewardError + rewardTVBound) / (1 - γ) =
        rewardError / (1 - γ) + rewardTVBound / (1 - γ) := by
    field_simp [ne_of_gt hden]
  rw [hsplit] at hdiv
  exact hdiv


/-- A coupling/union bound over at most L primitive transitions implies the
    corresponding terminal-kernel TV bound, including the probability cap 1. -/
theorem bounded_option_kernel_tv_bound
    (actualStepwiseTV : ℝ) (duration : ℕ) (primitiveTV : ℝ)
    (hProbability : actualStepwiseTV ≤ 1)
    (hCoupling : actualStepwiseTV ≤ (duration : ℝ) * primitiveTV) :
    actualStepwiseTV ≤ min 1 ((duration : ℝ) * primitiveTV) :=
  le_min hProbability hCoupling

/-- Once the primitive-to-option Bellman residual has been justified, the
    semi-MDP value gap has the discounted duration-sensitive TV constant. -/
theorem primitive_option_bellman_gap_bound
    (γ rewardError rewardBound optionTV gap : ℝ)
    (hγ1 : γ < 1)
    (hResidual :
      gap ≤ rewardError + (γ * rewardBound * optionTV) / (1 - γ) + γ * gap) :
    gap ≤ rewardError / (1 - γ)
      + γ * rewardBound * optionTV / (1 - γ) ^ 2 := by
  have h := semi_mdp_gap_bound γ rewardError
    ((γ * rewardBound * optionTV) / (1 - γ)) gap hγ1 hResidual
  have hden : 1 - γ ≠ 0 := by linarith
  have hsplit :
      ((γ * rewardBound * optionTV) / (1 - γ)) / (1 - γ)
      = γ * rewardBound * optionTV / (1 - γ) ^ 2 := by
    field_simp [hden]
  rw [hsplit] at h
  exact h


/-- Finite discounted-value residuals telescope to the policy return plus
    the terminal value. This is the algebraic core of the correctly weighted
    branch of per-decision doubly robust evaluation. -/
private theorem weighted_value_residual_telescope
    (γ : ℝ) (H : ℕ) (v : ℕ → ℝ) :
    (∑ t in Finset.range H, γ ^ t * (γ * v (t + 1) - v t))
      = γ ^ H * v H - v 0 := by
  induction H with
  | zero =>
      simp
  | succ H ih =>
      rw [Finset.sum_range_succ, ih]
      simp [pow_succ]
      ring

/-- With the policy-averaged Q-value equal to V at each step, the finite
    doubly robust residual sum telescopes. If the terminal value is zero,
    only the discounted rewards remain. -/
theorem doubly_robust_score_telescopes
    (γ : ℝ) (H : ℕ) (reward q v : ℕ → ℝ)
    (hQ : ∀ t, t < H → q t = v t) :
    v 0 + (∑ t in Finset.range H,
      γ ^ t * (reward t + γ * v (t + 1) - q t))
      = (∑ t in Finset.range H, γ ^ t * reward t) + γ ^ H * v H := by
  have hRewrite :
      (∑ t in Finset.range H,
        γ ^ t * (reward t + γ * v (t + 1) - q t))
      = (∑ t in Finset.range H,
        (γ ^ t * reward t + γ ^ t * (γ * v (t + 1) - v t))) := by
    apply Finset.sum_congr rfl
    intro t ht
    rw [hQ t (Finset.mem_range.mp ht)]
    ring
  rw [hRewrite, Finset.sum_add_distrib, weighted_value_residual_telescope]
  ring

/-- If the terminal value is zero, the doubly robust score's Bellman-residual
    algebra reduces exactly to the discounted reward sum. -/
theorem doubly_robust_score_terminal_zero
    (γ : ℝ) (H : ℕ) (reward q v : ℕ → ℝ)
    (hQ : ∀ t, t < H → q t = v t)
    (hTerminal : v H = 0) :
    v 0 + (∑ t in Finset.range H,
      γ ^ t * (reward t + γ * v (t + 1) - q t))
      = ∑ t in Finset.range H, γ ^ t * reward t := by
  rw [doubly_robust_score_telescopes γ H reward q v hQ, hTerminal]
  simp

end RAIA.Phase05
