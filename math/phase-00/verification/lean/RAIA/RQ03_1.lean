namespace RAIA.RQ03_1

/-- Two histories are equivalent when they have the same full future-query
    predictive profile and the same exact registered lineage. -/
def MarkedEquivalent
    {History Predictive Lineage : Type*}
    (predictive : History → Predictive)
    (lineage : History → Lineage)
    (h h' : History) : Prop :=
  predictive h = predictive h' ∧ lineage h = lineage h'

/-- An encoding is exact for the marked task if equal codes preserve
    both predictive profile and registered lineage. -/
def ExactMarkedEncoding
    {History Predictive Lineage Code : Type*}
    (predictive : History → Predictive)
    (lineage : History → Lineage)
    (encode : History → Code) : Prop :=
  ∀ h h', encode h = encode h' →
    MarkedEquivalent predictive lineage h h'

/-- The marked representation pairs the predictive profile with lineage. -/
def markedCode
    {History Predictive Lineage : Type*}
    (predictive : History → Predictive)
    (lineage : History → Lineage)
    (h : History) : Predictive × Lineage :=
  (predictive h, lineage h)

/-- Equality of the paired representation is exactly marked equivalence. -/
theorem marked_code_equal_iff
    {History Predictive Lineage : Type*}
    (predictive : History → Predictive)
    (lineage : History → Lineage)
    (h h' : History) :
    markedCode predictive lineage h = markedCode predictive lineage h' ↔
      MarkedEquivalent predictive lineage h h' := by
  constructor
  · intro heq
    exact ⟨congrArg Prod.fst heq, congrArg Prod.snd heq⟩
  · intro heq
    exact Prod.ext heq.1 heq.2

/-- The paired representation is exact for the marked task. -/
theorem marked_code_is_exact
    {History Predictive Lineage : Type*}
    (predictive : History → Predictive)
    (lineage : History → Lineage) :
    ExactMarkedEncoding predictive lineage
      (markedCode predictive lineage) := by
  intro h h' heq
  exact (marked_code_equal_iff predictive lineage h h').mp heq

/-- Every other exact marked encoding refines the paired representation. -/
theorem exact_encoding_refines_marked_code
    {History Predictive Lineage Code : Type*}
    (predictive : History → Predictive)
    (lineage : History → Lineage)
    (encode : History → Code)
    (hexact : ExactMarkedEncoding predictive lineage encode)
    (h h' : History)
    (heq : encode h = encode h') :
    markedCode predictive lineage h = markedCode predictive lineage h' := by
  apply (marked_code_equal_iff predictive lineage h h').mpr
  exact hexact h h' heq

/-- Two histories that differ in either marked coordinate cannot be merged. -/
theorem exact_encoding_separates_marked_histories
    {History Predictive Lineage Code : Type*}
    (predictive : History → Predictive)
    (lineage : History → Lineage)
    (encode : History → Code)
    (hexact : ExactMarkedEncoding predictive lineage encode)
    (h h' : History)
    (hdist : ¬ MarkedEquivalent predictive lineage h h') :
    encode h ≠ encode h' := by
  intro heq
  exact hdist (hexact h h' heq)

end RAIA.RQ03_1
