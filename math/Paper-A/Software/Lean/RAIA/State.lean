/-!
# Typed system state and derivation structure

This module formalizes the heterogeneous state product, tagged event space,
deterministic transition signature, finite-input derivation hyperedges, and
the chronological-rank acyclicity criterion.
-/

import Mathlib

set_option autoImplicit false

namespace RAIA

universe u v w x y

/-- The four separately typed coordinates of a RAIA system state. -/
structure SystemState
    (Parameter : Type u) (Memory : Type v) (Skill : Type w) (Provenance : Type x) where
  parameters : Parameter
  memories : Memory
  skills : Skill
  provenance : Provenance

/-- The disjoint event alternatives that may trigger a state transition. -/
inductive SystemEvent
    (Data : Type u) (Experience : Type v) (Validation : Type w)
    (Revocation : Type x) (Replacement : Type y) where
  | data : Data → SystemEvent Data Experience Validation Revocation Replacement
  | experience : Experience → SystemEvent Data Experience Validation Revocation Replacement
  | validation : Validation → SystemEvent Data Experience Validation Revocation Replacement
  | revocation : Revocation → SystemEvent Data Experience Validation Revocation Replacement
  | replacement : Replacement → SystemEvent Data Experience Validation Revocation Replacement

/-- A deterministic event-driven transition is a total state-and-event function. -/
abbrev DeterministicTransition (State : Type u) (Event : Type v) :=
  State → Event → State

/-- A directed derivation hyperedge records a nonempty finite input set,
an activity, and one derived output artifact. -/
structure DerivationHyperedge (Vertex : Type u) (Activity : Type v)
    [DecidableEq Vertex] where
  inputs : Finset Vertex
  input_nonempty : inputs.Nonempty
  activity : Activity
  output : Vertex

/-- The binary dependency relation induced by a set of derivation hyperedges. -/
def directDependency {Vertex : Type u} {Activity : Type v}
    [DecidableEq Vertex]
    (edges : Set (DerivationHyperedge Vertex Activity))
    (source target : Vertex) : Prop :=
  ∃ edge, edge ∈ edges ∧ source ∈ edge.inputs ∧ edge.output = target

/-- A nonempty directed path in a dependency relation. -/
inductive DependencyPath {Vertex : Type u}
    (relation : Vertex → Vertex → Prop) : Vertex → Vertex → Prop
  | single {source target : Vertex} :
      relation source target → DependencyPath relation source target
  | cons {source middle target : Vertex} :
      relation source middle →
      DependencyPath relation middle target →
      DependencyPath relation source target

/-- Along a path, a strictly increasing natural-number rank remains strictly increasing. -/
theorem rank_strict_along_path
    {Vertex : Type u}
    {relation : Vertex → Vertex → Prop}
    (rank : Vertex → Nat)
    (hRank : ∀ {source target}, relation source target →
      rank source < rank target)
    {source target : Vertex}
    (hPath : DependencyPath relation source target) :
    rank source < rank target := by
  induction hPath with
  | single hEdge =>
      exact hRank hEdge
  | cons hEdge _ ih =>
      exact Nat.lt_trans (hRank hEdge) ih

/-- A dependency relation with a strictly increasing rank has no nonempty directed cycle. -/
theorem no_directed_cycle_of_rank
    {Vertex : Type u}
    {relation : Vertex → Vertex → Prop}
    (rank : Vertex → Nat)
    (hRank : ∀ {source target}, relation source target →
      rank source < rank target)
    (vertex : Vertex) :
    ¬ DependencyPath relation vertex vertex := by
  intro hCycle
  have hStrict := rank_strict_along_path rank hRank hCycle
  exact (Nat.lt_irrefl (rank vertex)) hStrict

/-- A concrete inhabitant showing that the four-coordinate state type is nonempty. -/
def exampleSystemState : SystemState Nat Nat Nat Nat :=
  { parameters := 1
    memories := 2
    skills := 3
    provenance := 4 }

/-- A concrete one-input derivation hyperedge. -/
def exampleDerivationHyperedge : DerivationHyperedge (Fin 2) Unit :=
  { inputs := {0}
    input_nonempty := ⟨0, by simp⟩
    activity := ()
    output := 1 }

end RAIA
