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


/-- Convert an exponential-weights potential inequality into its regret form. -/
theorem regret_bound_from_potential
    (η lossGap priorCost varianceCost : ℝ)
    (hη : 0 < η)
    (hPotential : η * lossGap ≤ priorCost + varianceCost) :
    lossGap ≤ priorCost / η + varianceCost / η := by
  have hdiv : lossGap ≤ (priorCost + varianceCost) / η :=
    (le_div_iff₀ hη).2 (by simpa [mul_comm] using hPotential)
  have hsplit : (priorCost + varianceCost) / η
      = priorCost / η + varianceCost / η := by
    field_simp [ne_of_gt hη]
  rw [hsplit] at hdiv
  exact hdiv

/-- A comparator that is not represented in a fixed active registry can force
    linear regret in the one-slot-per-skill, no-reload model. -/
theorem omitted_skill_forces_linear_regret
    {Skill : Type} [Fintype Skill] [DecidableEq Skill]
    (capacity : ℕ) (retained : Finset Skill)
    (hCapacity : retained.card ≤ capacity)
    (hUniverse : capacity < Fintype.card Skill)
    (T : ℕ) :
    ∃ omitted : Skill, omitted ∉ retained ∧
      ∀ (chosen : Fin T → Skill),
        (∀ t, chosen t ∈ retained) →
        (∑ t : Fin T, (if chosen t ∈ retained then (1 : ℝ) else 0))
        - (∑ t : Fin T, (if omitted ∈ retained then (1 : ℝ) else 0))
        = (T : ℝ) := by
  obtain ⟨omitted, hOmitted⟩ :=
    bounded_memory_cannot_retain_every_skill capacity retained hCapacity hUniverse
  refine ⟨omitted, hOmitted, ?_⟩
  intro chosen hChosen
  have hEach : ∀ t : Fin T,
      (if chosen t ∈ retained then (1 : ℝ) else 0) = 1 := by
    intro t
    simp [hChosen t]
  simp_rw [hEach, if_neg hOmitted]
  simp

/-- Adding the registry's per-round approximation cost to the in-pool
    tracking regret gives a bound against the global comparator. -/
theorem tracking_regret_with_registry_gap
    (algorithmLoss projectedLoss globalLoss inPoolBound approximationGap : ℝ)
    (hInPool : algorithmLoss - projectedLoss ≤ inPoolBound)
    (hApprox : projectedLoss - globalLoss ≤ approximationGap) :
    algorithmLoss - globalLoss ≤ inPoolBound + approximationGap := by
  linarith


/-- A weighted storage budget and a positive minimum per-skill cost bound
    the number of resident skills. -/
theorem weighted_capacity_cardinality_bound
    (K : ℕ) (minimumSkillCost selectorCost storageBudget : ℝ)
    (hCost : 0 < minimumSkillCost + selectorCost)
    (hStorage : (K : ℝ) * (minimumSkillCost + selectorCost) ≤ storageBudget) :
    (K : ℝ) ≤ storageBudget / (minimumSkillCost + selectorCost) :=
  (le_div_iff₀ hCost).2 (by simpa [mul_comm] using hStorage)

/-- Regret bounds proved independently on availability-constant segments
    compose by summation across those segments. -/
theorem availability_segment_regret_sum
    {n : ℕ} (segmentRegret segmentBound : Fin n → ℝ)
    (hSegment : ∀ e, segmentRegret e ≤ segmentBound e) :
    (∑ e : Fin n, segmentRegret e) ≤ ∑ e : Fin n, segmentBound e :=
  Finset.sum_le_sum (fun e _ => hSegment e)

/-- When each admitted skill consumes at least the declared storage cost,
    the active-cost total is bounded below by cardinality times that cost. -/
theorem resident_storage_lower_bound
    {Skill : Type} [DecidableEq Skill]
    (retained : Finset Skill) (cost : Skill → ℝ) (minimumCost : ℝ)
    (hMinimum : ∀ skill ∈ retained, minimumCost ≤ cost skill) :
    (retained.card : ℝ) * minimumCost
      ≤ ∑ skill ∈ retained, cost skill := by
  calc
    (retained.card : ℝ) * minimumCost
        = ∑ skill ∈ retained, minimumCost := by simp
    _ ≤ ∑ skill ∈ retained, cost skill :=
      Finset.sum_le_sum (fun skill hSkill => hMinimum skill hSkill)


/-- Telescope a finite sum of successive potential differences. -/
theorem sum_range_sub_succ_telescope (n : ℕ) (potential : ℕ → ℝ) :
    (∑ t ∈ Finset.range n, (potential t - potential (t + 1))) =
      potential 0 - potential n := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      rw [Finset.sum_range_succ]
      rw [ih]
      ring

/-- A nonnegative terminal potential and a zero initial potential turn
    per-step potential inequalities into a cumulative regret inequality. -/
theorem regret_bound_from_step_potential
    (n : ℕ) (potential error regret : ℕ → ℝ)
    (hInitial : potential 0 = 0)
    (hTerminal : 0 ≤ potential n)
    (hStep : ∀ t, t < n →
      regret t ≤ potential t - potential (t + 1) + error t) :
    (∑ t ∈ Finset.range n, regret t) ≤
      ∑ t ∈ Finset.range n, error t := by
  have hsum :
      (∑ t ∈ Finset.range n, regret t) ≤
        ∑ t ∈ Finset.range n,
          (potential t - potential (t + 1) + error t) := by
    apply Finset.sum_le_sum
    intro t ht
    exact hStep t (Finset.mem_range.mp ht)
  calc
    (∑ t ∈ Finset.range n, regret t)
        ≤ ∑ t ∈ Finset.range n,
            (potential t - potential (t + 1) + error t) := hsum
    _ = (∑ t ∈ Finset.range n, (potential t - potential (t + 1))) +
        (∑ t ∈ Finset.range n, error t) := by
      rw [Finset.sum_add_distrib]
    _ = (potential 0 - potential n) +
        (∑ t ∈ Finset.range n, error t) := by
      rw [sum_range_sub_succ_telescope]
    _ ≤ ∑ t ∈ Finset.range n, error t := by
      rw [hInitial]
      linarith

end RAIA.Phase06
