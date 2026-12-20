module
public import Mathlib
public import RAIA.Phase04
public import RAIA.Phase04Superpopulation

@[expose] public section

namespace RAIA.Phase04.Assurance

open MeasureTheory ProbabilityTheory
open scoped NNReal

/-- A covered lower endpoint cannot falsely exceed a threshold when the
true effect is at or below that threshold. -/
theorem lower_bound_acceptance_is_sound
    (lower trueEffect threshold : ℝ)
    (hCoverage : lower ≤ trueEffect)
    (hAccept : threshold < lower) :
    threshold < trueEffect :=
  lt_of_lt_of_le hAccept hCoverage

/-- A covered upper endpoint cannot falsely reject an effect at or above
the threshold. -/
theorem upper_bound_rejection_is_sound
    (upper trueEffect threshold : ℝ)
    (hCoverage : trueEffect ≤ upper)
    (hReject : upper < threshold) :
    trueEffect < threshold :=
  lt_of_le_of_lt hCoverage hReject

/-- A separately justified estimand discrepancy expands a model interval
to contain the target estimand. -/
theorem calibrated_estimand_interval_contains_target
    (lower upper modelEffect targetEffect kappa : ℝ)
    (hLower : lower ≤ modelEffect)
    (hUpper : modelEffect ≤ upper)
    (hCalibration : |targetEffect - modelEffect| ≤ kappa) :
    lower - kappa ≤ targetEffect ∧ targetEffect ≤ upper + kappa := by
  have hAbs := abs_le.mp hCalibration
  constructor <;> linarith

/-- The generic countable union theorem turns pre-registered marginal
false-acceptance bounds into family-wise control. No independence between
the individual lesson tests is needed for this final union-bound step. -/
theorem familywise_false_acceptance_bound
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ]
    (trueEffect threshold : ℝ)
    (lower : ℕ → Ω → ℝ)
    (allocation : ℕ → ℝ≥0) (budget : ℝ≥0)
    (hSummable : Summable allocation)
    (hBudget : (∑' n, allocation n) ≤ budget)
    (hMarginal : ∀ n,
      μ.real {ω | trueEffect < lower n ω} ≤ (allocation n : ℝ)) :
    μ.real
      (⋃ n, {ω | trueEffect ≤ threshold ∧ threshold < lower n ω})
      ≤ (budget : ℝ) := by
  apply RAIA.Phase04.Superpopulation.anytime_union_bound μ
    (fun n ↦ {ω | trueEffect ≤ threshold ∧ threshold < lower n ω})
    allocation budget hSummable hBudget
  intro n
  calc
    μ.real {ω | trueEffect ≤ threshold ∧ threshold < lower n ω}
        ≤ μ.real {ω | trueEffect < lower n ω} := by
          have hSubset :
              {ω | trueEffect ≤ threshold ∧ threshold < lower n ω}
                ⊆ {ω | trueEffect < lower n ω} := by
            intro ω hω
            exact lt_of_le_of_lt hω.1 hω.2
          exact measureReal_mono hSubset (measure_ne_top μ _)
    _ ≤ (allocation n : ℝ) := hMarginal n

/-- Artifacts carry an origin root. The number of distinct represented roots
is not a proof that those roots are independent statistical samples. -/
def representedSamplingRoots
    {Artifact Root : Type*} [DecidableEq Root]
    (records : Finset (Artifact × Root)) : Finset Root :=
  records.image Prod.snd

theorem adding_derivative_does_not_add_new_sampling_root
    {Artifact Root : Type*} [DecidableEq Artifact] [DecidableEq Root]
    (records : Finset (Artifact × Root))
    (artifact : Artifact) (root : Root)
    (hRoot : root ∈ representedSamplingRoots records) :
    representedSamplingRoots (records ∪ {(artifact, root)}) =
      representedSamplingRoots records := by
  unfold representedSamplingRoots
  rw [Finset.image_union, Finset.image_singleton]
  exact Finset.union_eq_left.mpr
    (Finset.singleton_subset_iff.mpr hRoot)

/-- Population-average treatment effects do not determine an individual
episode effect: two finite potential-outcome populations can have identical
realized observations and identical average effects but different effects
for a specified unit. -/
def episodeAction (_i : Fin 2) : Bool := false
def episodePotentialZero (_i : Fin 2) : ℝ := 0
def episodePotentialOneA (i : Fin 2) : ℝ :=
  if i.val = 0 then 0 else 1
def episodePotentialOneB (i : Fin 2) : ℝ :=
  if i.val = 0 then 1 else 0
def episodeObservedA (i : Fin 2) : ℝ :=
  if episodeAction i then episodePotentialOneA i else episodePotentialZero i
def episodeObservedB (i : Fin 2) : ℝ :=
  if episodeAction i then episodePotentialOneB i else episodePotentialZero i
def episodeEffectA (i : Fin 2) : ℝ :=
  episodePotentialOneA i - episodePotentialZero i
def episodeEffectB (i : Fin 2) : ℝ :=
  episodePotentialOneB i - episodePotentialZero i
noncomputable def episodeAverageA : ℝ :=
  (episodeEffectA ⟨0, by decide⟩ + episodeEffectA ⟨1, by decide⟩) / 2
noncomputable def episodeAverageB : ℝ :=
  (episodeEffectB ⟨0, by decide⟩ + episodeEffectB ⟨1, by decide⟩) / 2

theorem average_effect_does_not_identify_episode_effect :
    (∀ i : Fin 2, episodeObservedA i = episodeObservedB i) ∧
    episodeAverageA = episodeAverageB ∧
    episodeEffectA ⟨0, by decide⟩ ≠ episodeEffectB ⟨0, by decide⟩ := by
  constructor
  · intro i
    simp [episodeObservedA, episodeObservedB, episodeAction]
  constructor
  · norm_num [episodeAverageA, episodeAverageB, episodeEffectA, episodeEffectB,
      episodePotentialOneA, episodePotentialOneB, episodePotentialZero]
  · norm_num [episodeEffectA, episodeEffectB, episodePotentialOneA,
      episodePotentialOneB, episodePotentialZero]

end RAIA.Phase04.Assurance
