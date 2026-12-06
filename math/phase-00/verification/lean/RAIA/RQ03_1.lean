import Mathlib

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

namespace RAIA.RQ03_1

/-- Histories are marked-future equivalent when every finite continuation
    produces the same query law and exact lineage record. -/
def MarkedFutureEquivalent
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (h h' : List Input) : Prop :=
  ∀ continuation q,
    law (h ++ continuation) q = law (h' ++ continuation) q ∧
    lineage (h ++ continuation) = lineage (h' ++ continuation)

/-- A code is exact for all future query continuations and lineage outputs. -/
def ExactMarkedFutureEncoding
    {Input Query Outcome Value Lineage Code : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (encode : List Input → Code) : Prop :=
  ∀ h h', encode h = encode h' →
    MarkedFutureEquivalent law lineage h h'

theorem marked_future_refl
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (h : List Input) :
    MarkedFutureEquivalent law lineage h h := by
  intro continuation q
  exact ⟨rfl, rfl⟩

theorem marked_future_symm
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    {h h' : List Input}
    (heq : MarkedFutureEquivalent law lineage h h') :
    MarkedFutureEquivalent law lineage h' h := by
  intro continuation q
  exact ⟨(heq continuation q).1.symm, (heq continuation q).2.symm⟩

theorem marked_future_trans
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    {h₁ h₂ h₃ : List Input}
    (h12 : MarkedFutureEquivalent law lineage h₁ h₂)
    (h23 : MarkedFutureEquivalent law lineage h₂ h₃) :
    MarkedFutureEquivalent law lineage h₁ h₃ := by
  intro continuation q
  exact ⟨(h12 continuation q).1.trans (h23 continuation q).1,
    (h12 continuation q).2.trans (h23 continuation q).2⟩

/-- The equivalence relation over complete histories and every allowed
    future continuation. -/
def markedFutureSetoid
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage) : Setoid (List Input) where
  r := MarkedFutureEquivalent law lineage
  iseqv := {
    refl := by
      intro h
      exact marked_future_refl law lineage h
    symm := by
      intro h h' heq
      exact marked_future_symm law lineage heq
    trans := by
      intro h h' h'' h12 h23
      exact marked_future_trans law lineage h12 h23
  }

/-- The marked continuation quotient: one class for each future query/lineage
    behavior. -/
def markedFutureCode
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (h : List Input) : Quotient (markedFutureSetoid law lineage) :=
  Quotient.mk (markedFutureSetoid law lineage) h

theorem marked_future_code_equal_iff
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (h h' : List Input) :
    markedFutureCode law lineage h = markedFutureCode law lineage h' ↔
      MarkedFutureEquivalent law lineage h h' := by
  constructor
  · intro heq
    exact Quotient.exact heq
  · intro heq
    exact Quotient.sound heq

/-- Appending the same next input is well-defined on marked-future classes.
    Hence the exact all-continuations quotient has a deterministic recursive
    update, even when the future query schedule can be changed. -/
def markedFutureUpdate
    {Input Query Outcome Value Lineage : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (x : Input) :
    Quotient (markedFutureSetoid law lineage) →
      Quotient (markedFutureSetoid law lineage) :=
  Quotient.lift
    (fun h : List Input =>
      Quotient.mk (markedFutureSetoid law lineage) (h ++ [x]))
    (by
      intro h h' heq
      apply Quotient.sound
      intro continuation q
      have hnext := heq (x :: continuation) q
      constructor
      · simpa [List.append_assoc] using hnext.1
      · simpa [List.append_assoc] using hnext.2)

/-- Every exact representation preserving all future query laws and lineage
    refines the marked-future quotient. -/
theorem exact_marked_future_encoding_refines
    {Input Query Outcome Value Lineage Code : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (encode : List Input → Code)
    (hexact : ExactMarkedFutureEncoding law lineage encode)
    (h h' : List Input)
    (heq : encode h = encode h') :
    markedFutureCode law lineage h = markedFutureCode law lineage h' := by
  apply Quotient.sound
  exact hexact h h' heq

/-- Distinct marked future behaviors cannot be merged by an exact encoder. -/
theorem exact_marked_future_encoding_separates
    {Input Query Outcome Value Lineage Code : Type*}
    (law : List Input → Query → Outcome → Value)
    (lineage : List Input → Lineage)
    (encode : List Input → Code)
    (hexact : ExactMarkedFutureEncoding law lineage encode)
    (h h' : List Input)
    (hdist : ¬ MarkedFutureEquivalent law lineage h h') :
    encode h ≠ encode h' := by
  intro heq
  exact hdist (hexact h h' heq)

end RAIA.RQ03_1
