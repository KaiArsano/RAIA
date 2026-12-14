import Mathlib

namespace RAIA.Phase06

/-- Replacing an optional skill with a new candidate. -/
def replaceOptional {Skill : Type} [DecidableEq Skill]
    (retained : Finset Skill) (candidate victim : Skill) : Finset Skill :=
  insert candidate (retained.erase victim)

/-- A protected set remains contained after an unprotected victim is replaced. -/
theorem replaceOptional_preserves_protected
    {Skill : Type} [DecidableEq Skill]
    (retained protectedSkills : Finset Skill) (candidate victim : Skill)
    (hProtected : protectedSkills ⊆ retained)
    (hVictim : victim ∉ protectedSkills) :
    protectedSkills ⊆ replaceOptional retained candidate victim := by
  intro x hx
  have hxne : x ≠ victim := by
    intro heq
    subst x
    exact hVictim hx
  exact Finset.mem_insert.mpr (Or.inr (Finset.mem_erase.mpr ⟨hxne, hProtected hx⟩))

/-- Candidate non-membership and victim membership make replacement cardinality-neutral. -/
theorem replaceOptional_card
    {Skill : Type} [DecidableEq Skill]
    (retained : Finset Skill) (candidate victim : Skill)
    (hCandidate : candidate ∉ retained)
    (hVictim : victim ∈ retained) :
    (replaceOptional retained candidate victim).card = retained.card := by
  have hCandidateErase : candidate ∉ retained.erase victim := by
    intro h
    exact hCandidate (Finset.mem_erase.mp h).2
  unfold replaceOptional
  rw [Finset.card_insert_of_notMem hCandidateErase]
  rw [Finset.card_erase_add_one hVictim]

/-- The replacement operation always retains its new candidate. -/
theorem replaceOptional_retains_candidate
    {Skill : Type} [DecidableEq Skill]
    (retained : Finset Skill) (candidate victim : Skill) :
    candidate ∈ replaceOptional retained candidate victim := by
  exact Finset.mem_insert.mpr (Or.inl rfl)

/-- A finite memory smaller than its universe must omit at least one skill. -/
theorem bounded_memory_cannot_retain_every_skill
    {Skill : Type} [Fintype Skill] [DecidableEq Skill]
    (capacity : ℕ) (retained : Finset Skill)
    (hCapacity : retained.card ≤ capacity)
    (hUniverse : capacity < Fintype.card Skill) :
    ∃ skill, skill ∉ retained := by
  by_contra h
  have hAll : ∀ skill, skill ∈ retained := by
    intro skill
    by_contra hAbsent
    exact h ⟨skill, hAbsent⟩
  have hSubset : (Finset.univ : Finset Skill) ⊆ retained := by
    intro skill hMem
    exact hAll skill
  have hCard := Finset.card_le_card hSubset
  simp at hCard
  omega

/-- A finite sum of stepwise drift bounds bounds the total signed drift. -/
theorem accumulated_stability_budget
    (n : ℕ) (loss budget : Fin n → ℝ)
    (hStep : ∀ i, |loss i| ≤ budget i) :
    |∑ i : Fin n, loss i| ≤ ∑ i : Fin n, budget i := by
  calc
    |∑ i : Fin n, loss i| ≤ ∑ i : Fin n, |loss i| :=
      Finset.abs_sum_le_sum_abs loss Finset.univ
    _ ≤ ∑ i : Fin n, budget i :=
      Finset.sum_le_sum (fun i hi => hStep i)

/-- If total validated gains have a lower bound and retention losses an upper bound,
    the net change has the corresponding lower bound. -/
theorem stability_plasticity_lower_bound
    (n : ℕ) (base gainLower : ℝ)
    (gain loss lossBudget : Fin n → ℝ)
    (hGain : gainLower ≤ ∑ i : Fin n, gain i)
    (hLoss : ∀ i, |loss i| ≤ lossBudget i) :
    base + gainLower - (∑ i : Fin n, lossBudget i) ≤
      base + (∑ i : Fin n, gain i) - (∑ i : Fin n, loss i) := by
  have hAccum := accumulated_stability_budget n loss lossBudget hLoss
  have hSigned : (∑ i : Fin n, loss i) ≤ ∑ i : Fin n, lossBudget i :=
    le_trans (le_abs_self _) hAccum
  linarith

/-- A cumulative regret budget implies the corresponding average-regret bound. -/
theorem average_regret_bound
    (n : ℕ) (regret : Fin n → ℝ) (budget : ℝ)
    (hRegret : ∑ i : Fin n, regret i ≤ budget)
    (hHorizon : 0 < n) :
    (∑ i : Fin n, regret i) / (n : ℝ) ≤ budget / (n : ℝ) := by
  have hn : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hHorizon
  exact div_le_div_of_nonneg_right hRegret hn.le


/-- A local dependency path bound propagates through a nonnegative
    performance-sensitivity constant. -/
theorem dependency_head_drift_bound
    (sensitivity movement pathBound drift : ℝ)
    (hSensitivity : 0 ≤ sensitivity)
    (hMovement : movement ≤ pathBound)
    (hDrift : drift ≤ sensitivity * movement) :
    drift ≤ sensitivity * pathBound := by
  have hScaled : sensitivity * movement ≤ sensitivity * pathBound :=
    mul_le_mul_of_nonneg_left hMovement hSensitivity
  exact le_trans hDrift hScaled

end RAIA.Phase06
