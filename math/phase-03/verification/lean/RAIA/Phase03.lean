namespace RAIA.Phase03

/-- Histories are predictively equivalent when every declared query assigns
    the same value to every outcome. -/
def PredictivelyEquivalent
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value)
    (h h' : History) : Prop :=
  ∀ q y, law q h y = law q h' y

/-- An encoding is exact when equal encodings imply equal query laws. -/
def ExactEncoding
    {History Query Outcome Value Code : Type*}
    (law : Query → History → Outcome → Value)
    (encode : History → Code) : Prop :=
  ∀ h h', encode h = encode h' →
    PredictivelyEquivalent law h h'

theorem signature_eq_iff_equivalent
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value)
    (h h' : History) :
    (∀ q y, law q h y = law q h' y) ↔
      PredictivelyEquivalent law h h' := by
  rfl

/-- An exact encoding cannot merge histories distinguished by a future query. -/
theorem exact_encoding_respects_equivalence
    {History Query Outcome Value Code : Type*}
    (law : Query → History → Outcome → Value)
    (encode : History → Code)
    (hexact : ExactEncoding law encode)
    (h h' : History)
    (hcode : encode h = encode h') :
    PredictivelyEquivalent law h h' := by
  exact hexact h h' hcode

/-- Distinguishable histories must receive different codes. -/
theorem exact_encoding_separates_distinguishable_histories
    {History Query Outcome Value Code : Type*}
    (law : Query → History → Outcome → Value)
    (encode : History → Code)
    (hexact : ExactEncoding law encode)
    (h h' : History)
    (hdist : ¬ PredictivelyEquivalent law h h') :
    encode h ≠ encode h' := by
  intro heq
  exact hdist (hexact h h' heq)

theorem predictive_equivalence_refl
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value)
    (h : History) :
    PredictivelyEquivalent law h h := by
  intro q y
  rfl

theorem predictive_equivalence_symm
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value)
    {h h' : History}
    (heq : PredictivelyEquivalent law h h') :
    PredictivelyEquivalent law h' h := by
  intro q y
  exact (heq q y).symm

theorem predictive_equivalence_trans
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value)
    {h₁ h₂ h₃ : History}
    (h12 : PredictivelyEquivalent law h₁ h₂)
    (h23 : PredictivelyEquivalent law h₂ h₃) :
    PredictivelyEquivalent law h₁ h₃ := by
  intro q y
  exact (h12 q y).trans (h23 q y)

end RAIA.Phase03
