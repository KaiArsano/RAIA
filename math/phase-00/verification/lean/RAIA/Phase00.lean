namespace RAIA.Phase00

universe u up um uk ug ue

/-- The four typed components of a RAIA system state. -/
structure SystemState
    (Parameters : Type up)
    (Memory : Type um)
    (Skills : Type uk)
    (Provenance : Type ug) where
  parameters : Parameters
  memory : Memory
  skills : Skills
  provenance : Provenance

/-- A deterministic transition assigns one state to each state/event pair. -/
abbrev DeterministicTransition (State Event : Type u) :=
  State → Event → State

/-- A stochastic transition returns an element of a designated distribution type.
    The probability-measure axioms belong to the chosen Distribution type. -/
abbrev StochasticTransition (State Event Distribution : Type u) :=
  State → Event → Distribution

/-- Event tags keep semantically different event classes distinct. -/
inductive SystemEvent
    (NewData Experience Validation Revocation Replacement : Type ue) where
  | newData : NewData → SystemEvent NewData Experience Validation Revocation Replacement
  | experience : Experience → SystemEvent NewData Experience Validation Revocation Replacement
  | validation : Validation → SystemEvent NewData Experience Validation Revocation Replacement
  | revocation : Revocation → SystemEvent NewData Experience Validation Revocation Replacement
  | replacement : Replacement → SystemEvent NewData Experience Validation Revocation Replacement

/-- A finite artifact set is represented extensionally by its membership predicate.
    The list is only a finiteness witness: its order and duplicate entries do not
    affect the meaning of the represented set. This avoids adding a Mathlib dependency. -/
structure FiniteArtifactSet (Artifact : Type ug) where
  contains : Artifact → Prop
  finiteEnumeration : ∃ enumeration : List Artifact,
    ∀ artifact, contains artifact ↔ artifact ∈ enumeration

/-- A derivation hyperedge has a finite set of inputs and one output.
    A strict time rank is used only for derivation relations that should be acyclic. -/
structure TimedProvenanceHyperedge (Artifact : Type ug)
    (time : Artifact → Nat) where
  inputs : FiniteArtifactSet Artifact
  output : Artifact
  inputPrecedesOutput :
    ∀ {input : Artifact}, inputs.contains input → time input < time output

/-- Deterministic functionality: the same input pair cannot have two different outputs. -/
theorem deterministic_output_unique
    {State Event : Type u}
    (transition : DeterministicTransition State Event)
    {state : State} {event : Event}
    {output₁ output₂ : State}
    (h₁ : transition state event = output₁)
    (h₂ : transition state event = output₂) :
    output₁ = output₂ := by
  exact h₁.symm.trans h₂

/-- Extensionality of the four-component product state. -/
theorem state_ext
    {Parameters : Type up}
    {Memory : Type um}
    {Skills : Type uk}
    {Provenance : Type ug}
    {left right : SystemState Parameters Memory Skills Provenance}
    (hParameters : left.parameters = right.parameters)
    (hMemory : left.memory = right.memory)
    (hSkills : left.skills = right.skills)
    (hProvenance : left.provenance = right.provenance) :
    left = right := by
  cases left with
  | mk lp lm lk lg =>
    cases right with
    | mk rp rm rk rg =>
      simp_all

/-- Strict natural-number ordering is transitive. -/
theorem chronological_order_transitive
    {Artifact : Type ug}
    (time : Artifact → Nat)
    {a b c : Artifact}
    (hab : time a < time b)
    (hbc : time b < time c) :
    time a < time c :=
  Nat.lt_trans hab hbc

/-- A strict time ordering cannot contain a self-loop. -/
theorem strict_time_order_excludes_self_loop
    {Artifact : Type ug}
    (time : Artifact → Nat)
    (a : Artifact)
    (h : time a < time a) :
    False :=
  Nat.lt_irrefl (time a) h

/-- Projection of the well-formedness invariant encoded in a timed hyperedge.
    This is not an independent derivation for arbitrary hyperedges. -/
theorem hyperedge_inputs_precede_output
    {Artifact : Type ug}
    {time : Artifact → Nat}
    (edge : TimedProvenanceHyperedge Artifact time)
    {input : Artifact}
    (hInput : edge.inputs.contains input) :
    time input < time edge.output :=
  edge.inputPrecedesOutput hInput

end RAIA.Phase00
