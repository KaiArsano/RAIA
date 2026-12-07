/-!
# Query-relative predictive equivalence

The query-law family defines which histories are indistinguishable for the
declared future-query set. Its quotient is exact and is coarser than every
deterministic representation that is exactly sufficient for those queries.
Registered lineage is retained as a separate product coordinate.
-/

import Mathlib

set_option autoImplicit false

namespace RAIA

universe u v w x

/-- Two histories are predictively equivalent when every declared future
query has the same conditional law at both histories. -/
def predictivelyEquivalent
    {History : Type u} {Query : Type v} {Law : Type w}
    (queryLaw : Query → History → Law)
    (left right : History) : Prop :=
  ∀ query, queryLaw query left = queryLaw query right

/-- The equivalence relation induced by a fixed family of future-query laws. -/
def predictiveSetoid
    {History : Type u} {Query : Type v} {Law : Type w}
    (queryLaw : Query → History → Law) : Setoid History where
  r := predictivelyEquivalent queryLaw
  iseqv := ⟨
    (by
      intro history query
      rfl),
    (by
      intro left right h query
      exact (h query).symm),
    (by
      intro first second third h₁ h₂ query
      exact (h₁ query).trans (h₂ query))
  ⟩

/-- The quotient state that identifies exactly predictively equivalent histories. -/
def predictiveCode
    {History : Type u} {Query : Type v} {Law : Type w}
    (queryLaw : Query → History → Law) (history : History) :
    Quotient (predictiveSetoid queryLaw) :=
  Quotient.mk (predictiveSetoid queryLaw) history

/-- Equality of predictive quotient codes is equivalent to equality of
every declared future-query law. -/
theorem predictiveCode_eq_iff
    {History : Type u} {Query : Type v} {Law : Type w}
    (queryLaw : Query → History → Law)
    (left right : History) :
    predictiveCode queryLaw left = predictiveCode queryLaw right
      ↔ predictivelyEquivalent queryLaw left right := by
  constructor
  · intro hCode
    exact Quotient.exact hCode
  · intro hEquivalent
    exact Quotient.sound hEquivalent

/-- A deterministic representation is exactly sufficient for a query
family when equal representations imply equal future-query laws. -/
def ExactlyPredictiveSufficient
    {History : Type u} {Query : Type v} {Law : Type w} {Code : Type x}
    (queryLaw : Query → History → Law)
    (representation : History → Code) : Prop :=
  ∀ left right, representation left = representation right →
    predictivelyEquivalent queryLaw left right

/-- The predictive quotient is exactly sufficient for its declared query family. -/
theorem predictiveCode_exactly_sufficient
    {History : Type u} {Query : Type v} {Law : Type w}
    (queryLaw : Query → History → Law) :
    ExactlyPredictiveSufficient queryLaw (predictiveCode queryLaw) := by
  intro left right hCode
  exact (predictiveCode_eq_iff queryLaw left right).mp hCode

/-- Every exactly sufficient deterministic representation refines the
predictive-equivalence partition. -/
theorem exact_representation_refines_predictive_quotient
    {History : Type u} {Query : Type v} {Law : Type w} {Code : Type x}
    (queryLaw : Query → History → Law)
    (representation : History → Code)
    (hSufficient : ExactlyPredictiveSufficient queryLaw representation)
    (left right : History)
    (hSameCode : representation left = representation right) :
    predictiveCode queryLaw left = predictiveCode queryLaw right := by
  apply Quotient.sound
  exact hSufficient left right hSameCode

/-- Pair a predictive quotient code with the registered lineage value. -/
def predictiveWithLineage
    {History : Type u} {Query : Type v} {Law : Type w} {Lineage : Type x}
    (queryLaw : Query → History → Law)
    (lineage : History → Lineage) :
    History → Quotient (predictiveSetoid queryLaw) × Lineage :=
  fun history => (predictiveCode queryLaw history, lineage history)

/-- Equality of paired predictive-lineage representations preserves both
all declared query laws and the registered lineage value. -/
theorem paired_representation_preserves_components
    {History : Type u} {Query : Type v} {Law : Type w} {Lineage : Type x}
    (queryLaw : Query → History → Law)
    (lineage : History → Lineage)
    (left right : History)
    (hPair : predictiveWithLineage queryLaw lineage left =
      predictiveWithLineage queryLaw lineage right) :
    predictivelyEquivalent queryLaw left right ∧
      lineage left = lineage right := by
  constructor
  · apply (predictiveCode_eq_iff queryLaw left right).mp
    exact congrArg Prod.fst hPair
  · exact congrArg Prod.snd hPair

end RAIA
