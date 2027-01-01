import Mathlib

namespace RAIA.Phase09

/-- The five semantic obligations for a transition from an initial state
    to a post-request state. -/
structure AuditSpecification (State : Type*) where
  storageRemoved : State → State → Prop
  lineageTreated : State → State → Prop
  unlearningSatisfied : State → State → Prop
  retainedCapabilitySatisfied : State → State → Prop
  verifierReliable : State → State → Prop

/-- Evidence checks are state-transition predicates, indexed by the exact
    specification they are intended to support. -/
structure AuditEvidence (State : Type*) (Q : AuditSpecification State) where
  storage : State → State → Bool
  lineage : State → State → Bool
  unlearning : State → State → Bool
  retention : State → State → Bool
  reliability : State → State → Bool

/-- The verifier V(S,S',Q): accept exactly when all five checks pass. -/
def V {State : Type*} (Q : AuditSpecification State)
    (e : AuditEvidence State Q) (initial post : State) : Prop :=
  e.storage initial post = true ∧
  e.lineage initial post = true ∧
  e.unlearning initial post = true ∧
  e.retention initial post = true ∧
  e.reliability initial post = true

def AllRequirements {State : Type*}
    (Q : AuditSpecification State) (initial post : State) : Prop :=
  Q.storageRemoved initial post ∧
  Q.lineageTreated initial post ∧
  Q.unlearningSatisfied initial post ∧
  Q.retainedCapabilitySatisfied initial post ∧
  Q.verifierReliable initial post

/-- A passing evidence check must imply its corresponding semantic fact. -/
structure SoundnessContract {State : Type*}
    (Q : AuditSpecification State) (e : AuditEvidence State Q) : Prop where
  storage_sound : ∀ initial post,
    e.storage initial post = true → Q.storageRemoved initial post
  lineage_sound : ∀ initial post,
    e.lineage initial post = true → Q.lineageTreated initial post
  unlearning_sound : ∀ initial post,
    e.unlearning initial post = true → Q.unlearningSatisfied initial post
  retention_sound : ∀ initial post,
    e.retention initial post = true →
      Q.retainedCapabilitySatisfied initial post
  reliability_sound : ∀ initial post,
    e.reliability initial post = true → Q.verifierReliable initial post

/-- A true semantic fact must be represented by a passing evidence check.
    This is completeness relative to the declared evidence schema. -/
structure CompletenessContract {State : Type*}
    (Q : AuditSpecification State) (e : AuditEvidence State Q) : Prop where
  storage_complete : ∀ initial post,
    Q.storageRemoved initial post → e.storage initial post = true
  lineage_complete : ∀ initial post,
    Q.lineageTreated initial post → e.lineage initial post = true
  unlearning_complete : ∀ initial post,
    Q.unlearningSatisfied initial post → e.unlearning initial post = true
  retention_complete : ∀ initial post,
    Q.retainedCapabilitySatisfied initial post →
      e.retention initial post = true
  reliability_complete : ∀ initial post,
    Q.verifierReliable initial post → e.reliability initial post = true

theorem accepted_implies_requirements
    {State : Type*} (Q : AuditSpecification State)
    (e : AuditEvidence State Q) (initial post : State)
    (contract : SoundnessContract Q e)
    (h : V Q e initial post) :
    AllRequirements Q initial post := by
  rcases h with ⟨hs, hl, hu, hr, hv⟩
  exact ⟨contract.storage_sound initial post hs,
    contract.lineage_sound initial post hl,
    contract.unlearning_sound initial post hu,
    contract.retention_sound initial post hr,
    contract.reliability_sound initial post hv⟩

theorem requirements_imply_acceptance
    {State : Type*} (Q : AuditSpecification State)
    (e : AuditEvidence State Q) (initial post : State)
    (contract : CompletenessContract Q e)
    (h : AllRequirements Q initial post) :
    V Q e initial post := by
  rcases h with ⟨hs, hl, hu, hr, hv⟩
  exact ⟨contract.storage_complete initial post hs,
    contract.lineage_complete initial post hl,
    contract.unlearning_complete initial post hu,
    contract.retention_complete initial post hr,
    contract.reliability_complete initial post hv⟩

/-- A normalized finite-union risk measure. The finite-union property is an
    explicit probability axiom of this abstract interface; this file does
    not claim to calibrate any concrete test. -/
structure SubadditiveRisk (Ω : Type*) where
  mass : Set Ω → ℝ
  mass_nonnegative : ∀ A, 0 ≤ mass A
  mass_empty : mass ∅ = 0
  mass_univ : mass Set.univ = 1
  mass_mono : ∀ {A B : Set Ω}, A ⊆ B → mass A ≤ mass B
  finite_union_subadditive : ∀ {k : Nat} (events : Fin k → Set Ω),
    mass {ω | ∃ i, ω ∈ events i} ≤ ∑ i : Fin k, mass (events i)

theorem finite_union_error_bound
    {Ω : Type*} (risk : SubadditiveRisk Ω)
    {k : Nat} (events : Fin k → Set Ω) :
    risk.mass {ω | ∃ i, ω ∈ events i} ≤
      ∑ i : Fin k, risk.mass (events i) :=
  risk.finite_union_subadditive events

/-- The five component-level truth values and audit decisions for one
    randomized or sample-dependent audit outcome. -/
structure StatisticalAudit (Ω : Type*) where
  requirementHolds : Ω → Fin 5 → Bool
  evidencePasses : Ω → Fin 5 → Bool

def allRequirementsTrue {Ω : Type*}
    (audit : StatisticalAudit Ω) (ω : Ω) : Prop :=
  ∀ i : Fin 5, audit.requirementHolds ω i = true

def evidenceAccepts {Ω : Type*}
    (audit : StatisticalAudit Ω) (ω : Ω) : Prop :=
  ∀ i : Fin 5, audit.evidencePasses ω i = true

/-- A false positive is an audit acceptance when at least one requirement
    is false. The positive decision is "the system satisfies the contract." -/
def falsePositiveEvent {Ω : Type*}
    (audit : StatisticalAudit Ω) : Set Ω :=
  {ω | (∃ i : Fin 5, audit.requirementHolds ω i = false) ∧
    evidenceAccepts audit ω}

/-- A false negative is rejection of a state satisfying all five obligations. -/
def falseNegativeEvent {Ω : Type*}
    (audit : StatisticalAudit Ω) : Set Ω :=
  {ω | allRequirementsTrue audit ω ∧ ¬ evidenceAccepts audit ω}

/-- A component error occurs when its evidence decision disagrees with truth. -/
def componentErrorEvent {Ω : Type*}
    (audit : StatisticalAudit Ω) (i : Fin 5) : Set Ω :=
  {ω | audit.evidencePasses ω i ≠ audit.requirementHolds ω i}

def componentErrorUnion {Ω : Type*}
    (audit : StatisticalAudit Ω) : Set Ω :=
  {ω | ∃ i : Fin 5, ω ∈ componentErrorEvent audit i}

theorem false_positive_subset_component_errors
    {Ω : Type*} (audit : StatisticalAudit Ω) :
    falsePositiveEvent audit ⊆ componentErrorUnion audit := by
  intro ω h
  change (∃ i : Fin 5, audit.requirementHolds ω i = false) ∧
    evidenceAccepts audit ω at h
  rcases h with ⟨⟨i, hFalse⟩, hAccept⟩
  refine ⟨i, ?_⟩
  change audit.evidencePasses ω i ≠ audit.requirementHolds ω i
  rw [hAccept i, hFalse]
  decide

theorem false_negative_subset_component_errors
    {Ω : Type*} (audit : StatisticalAudit Ω) :
    falseNegativeEvent audit ⊆ componentErrorUnion audit := by
  intro ω h
  change allRequirementsTrue audit ω ∧
    ¬ evidenceAccepts audit ω at h
  rcases h with ⟨hValid, hReject⟩
  by_contra hNoError
  change ¬ (∃ i : Fin 5,
    audit.evidencePasses ω i ≠ audit.requirementHolds ω i) at hNoError
  apply hReject
  intro i
  have hEq : audit.evidencePasses ω i =
      audit.requirementHolds ω i := by
    by_contra hNe
    exact hNoError ⟨i, hNe⟩
  rw [hEq, hValid i]

theorem false_positive_rate_le_component_error_budget
    {Ω : Type*} (risk : SubadditiveRisk Ω)
    (audit : StatisticalAudit Ω) (epsilon : Fin 5 → ℝ)
    (hComponents : ∀ i : Fin 5,
      risk.mass (componentErrorEvent audit i) ≤ epsilon i) :
    risk.mass (falsePositiveEvent audit) ≤ ∑ i : Fin 5, epsilon i := by
  calc
    risk.mass (falsePositiveEvent audit)
        ≤ risk.mass (componentErrorUnion audit) :=
      risk.mass_mono (false_positive_subset_component_errors audit)
    _ ≤ ∑ i : Fin 5, risk.mass (componentErrorEvent audit i) :=
      finite_union_error_bound risk (fun i => componentErrorEvent audit i)
    _ ≤ ∑ i : Fin 5, epsilon i := by
      apply Finset.sum_le_sum
      intro i hi
      exact hComponents i

theorem false_negative_rate_le_component_error_budget
    {Ω : Type*} (risk : SubadditiveRisk Ω)
    (audit : StatisticalAudit Ω) (epsilon : Fin 5 → ℝ)
    (hComponents : ∀ i : Fin 5,
      risk.mass (componentErrorEvent audit i) ≤ epsilon i) :
    risk.mass (falseNegativeEvent audit) ≤ ∑ i : Fin 5, epsilon i := by
  calc
    risk.mass (falseNegativeEvent audit)
        ≤ risk.mass (componentErrorUnion audit) :=
      risk.mass_mono (false_negative_subset_component_errors audit)
    _ ≤ ∑ i : Fin 5, risk.mass (componentErrorEvent audit i) :=
      finite_union_error_bound risk (fun i => componentErrorEvent audit i)
    _ ≤ ∑ i : Fin 5, epsilon i := by
      apply Finset.sum_le_sum
      intro i hi
      exact hComponents i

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
