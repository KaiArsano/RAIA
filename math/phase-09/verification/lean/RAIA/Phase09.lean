import Mathlib

namespace RAIA.Phase09

/-- Proof-bearing evidence predicates for the five audit obligations. -/
structure AuditEvidence where
  storage : Prop
  lineage : Prop
  unlearning : Prop
  retention : Prop
  reliability : Prop

def accepts (e : AuditEvidence) : Prop :=
  e.storage ∧ e.lineage ∧ e.unlearning ∧ e.retention ∧ e.reliability

structure AuditFacts where
  storageRemoved : Prop
  lineageTreated : Prop
  unlearningSatisfied : Prop
  retainedCapabilitySatisfied : Prop
  verifierReliable : Prop

def AllRequirements (r : AuditFacts) : Prop :=
  r.storageRemoved ∧ r.lineageTreated ∧ r.unlearningSatisfied ∧
    r.retainedCapabilitySatisfied ∧ r.verifierReliable

structure SoundnessContract (e : AuditEvidence) (r : AuditFacts) : Prop where
  storage_sound : e.storage → r.storageRemoved
  lineage_sound : e.lineage → r.lineageTreated
  unlearning_sound : e.unlearning → r.unlearningSatisfied
  retention_sound : e.retention → r.retainedCapabilitySatisfied
  reliability_sound : e.reliability → r.verifierReliable

structure CompletenessContract (e : AuditEvidence) (r : AuditFacts) : Prop where
  storage_complete : r.storageRemoved → e.storage
  lineage_complete : r.lineageTreated → e.lineage
  unlearning_complete : r.unlearningSatisfied → e.unlearning
  retention_complete : r.retainedCapabilitySatisfied → e.retention
  reliability_complete : r.verifierReliable → e.reliability

theorem accepted_implies_requirements
    (e : AuditEvidence) (r : AuditFacts)
    (contract : SoundnessContract e r)
    (h : accepts e) :
    AllRequirements r := by
  rcases h with ⟨hs, hl, hu, hr, hv⟩
  exact ⟨contract.storage_sound hs, contract.lineage_sound hl,
    contract.unlearning_sound hu, contract.retention_sound hr,
    contract.reliability_sound hv⟩

theorem requirements_imply_acceptance
    (e : AuditEvidence) (r : AuditFacts)
    (contract : CompletenessContract e r)
    (h : AllRequirements r) :
    accepts e := by
  rcases h with ⟨hs, hl, hu, hr, hv⟩
  exact ⟨contract.storage_complete hs, contract.lineage_complete hl,
    contract.unlearning_complete hu, contract.retention_complete hr,
    contract.reliability_complete hv⟩

structure SubadditiveRisk (Ω : Type*) where
  mass : Set Ω → ℝ
  mass_nonnegative : ∀ A, 0 ≤ mass A
  mass_empty : mass ∅ = 0
  mass_univ : mass Set.univ = 1
  union_subadditive : ∀ A B, mass (A ∪ B) ≤ mass A + mass B

def eventUnion {Ω : Type*} : List (Set Ω) → Set Ω
  | [] => ∅
  | event :: rest => event ∪ eventUnion rest

theorem finite_union_error_bound {Ω : Type*}
    (risk : SubadditiveRisk Ω) (events : List (Set Ω)) :
    risk.mass (eventUnion events) ≤ (events.map risk.mass).sum := by
  induction events with
  | nil =>
      simp [eventUnion, risk.mass_empty]
  | cons event rest ih =>
      calc
        risk.mass (eventUnion (event :: rest)) =
            risk.mass (event ∪ eventUnion rest) := rfl
        _ ≤ risk.mass event + risk.mass (eventUnion rest) :=
            risk.union_subadditive event (eventUnion rest)
        _ ≤ risk.mass event + (rest.map risk.mass).sum :=
            add_le_add le_rfl ih
        _ = ((event :: rest).map risk.mass).sum := by simp

theorem observation_collision_impossibility
    {State Outcome : Type*}
    (observe : State → Outcome)
    (forgotten : State → Prop)
    (judge : Outcome → Bool)
    (x y : State)
    (sameTranscript : observe x = observe y)
    (differentInternalFact : forgotten x ∧ ¬ forgotten y) :
    ¬ (∀ s, (judge (observe s) = true) ↔ forgotten s) := by
  intro exactDecision
  have acceptsX : judge (observe x) = true :=
    (exactDecision x).mpr differentInternalFact.1
  have rejectsY : judge (observe y) ≠ true := by
    intro acceptsY
    exact differentInternalFact.2 ((exactDecision y).mp acceptsY)
  rw [sameTranscript] at acceptsX
  exact rejectsY acceptsX

end RAIA.Phase09
