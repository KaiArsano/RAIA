import Mathlib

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

/-- Predictive equivalence forms the setoid used to construct the quotient. -/
def predictiveSetoid
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value) : Setoid History where
  r := PredictivelyEquivalent law
  iseqv := {
    refl := by
      intro h
      exact predictive_equivalence_refl law h
    symm := by
      intro h h' heq
      exact predictive_equivalence_symm law heq
    trans := by
      intro h h' h'' h12 h23
      exact predictive_equivalence_trans law h12 h23
  }

/-- The actual quotient code: one quotient class per future-query law. -/
def quotientCode
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value)
    (h : History) : Quotient (predictiveSetoid law) :=
  Quotient.mk (predictiveSetoid law) h

/-- Quotient equality is exactly predictive equivalence. -/
theorem quotient_code_equal_iff
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value)
    (h h' : History) :
    quotientCode law h = quotientCode law h' ↔
      PredictivelyEquivalent law h h' := by
  constructor
  · intro hcode
    exact Quotient.exact hcode
  · intro heq
    exact Quotient.sound heq

/-- The constructed quotient is an exact predictive encoding. -/
theorem quotient_code_is_exact
    {History Query Outcome Value : Type*}
    (law : Query → History → Outcome → Value) :
    ExactEncoding law (quotientCode law) := by
  intro h h' hcode
  exact Quotient.exact hcode

/-- Every exact deterministic encoding can merge only histories in one
    predictive-equivalence class, hence it refines the quotient partition. -/
theorem exact_encoding_refines_quotient
    {History Query Outcome Value Code : Type*}
    (law : Query → History → Outcome → Value)
    (encode : History → Code)
    (hexact : ExactEncoding law encode)
    (h h' : History)
    (hcode : encode h = encode h') :
    quotientCode law h = quotientCode law h' := by
  apply Quotient.sound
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

/-- A predictive quotient can carry an independent exact lineage sidecar. -/
def predictiveLineageCode
    {History Query Outcome Value Source : Type*}
    (law : Query → History → Outcome → Value)
    (lineage : History → Source)
    (h : History) : Quotient (predictiveSetoid law) × Source :=
  (quotientCode law h, lineage h)

/-- Equality of the pair preserves both future-query laws and registered
    lineage. -/
theorem predictive_lineage_code_preserves_both
    {History Query Outcome Value Source : Type*}
    (law : Query → History → Outcome → Value)
    (lineage : History → Source)
    (h h' : History)
    (hpair : predictiveLineageCode law lineage h =
      predictiveLineageCode law lineage h') :
    PredictivelyEquivalent law h h' ∧ lineage h = lineage h' := by
  constructor
  · have hquot := congrArg Prod.fst hpair
    exact Quotient.exact hquot
  · exact congrArg Prod.snd hpair

/-- An exact persistence codec reconstructs every declared record field. -/
structure PersistenceCodec (Record Bytes : Type) where
  encode : Record → Bytes
  decode : Bytes → Record
  roundTrip : ∀ record, decode (encode record) = record

theorem persistence_codec_restores_record
    {Record Bytes : Type}
    (codec : PersistenceCodec Record Bytes)
    (record : Record) :
    codec.decode (codec.encode record) = record :=
  codec.roundTrip record

/-- Mathematical identity fields carried by a persisted experience snapshot.
    Version labels identify semantics; they do not prove compatibility. -/
structure ExperienceSnapshot
    (EpisodeId RecordId ParentId Payload Lineage Version EvidenceStatus TransformId : Type) where
  episodeId : EpisodeId
  recordId : RecordId
  parentId : Option ParentId
  payload : Payload
  registeredLineage : Lineage
  environmentVersion : Version
  modelVersion : Version
  queryClassVersion : Version
  representationVersion : Version
  provenanceVersion : Version
  evidenceStatus : EvidenceStatus
  transformationId : TransformId

end RAIA.Phase03
