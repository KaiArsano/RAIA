/-!
# Provenance reachability and least inspection closure

Derivation hyperedges are projected to a direct dependency relation. The
inspection closure is reflexive-transitive reachability from the requested
source set; it is not a deletion operation or a causal-effect estimate.
-/

import Mathlib
import RAIA.State

set_option autoImplicit false

namespace RAIA

universe u v

/-- Reflexive-transitive reachability in a directed relation. -/
inductive Reachable {Vertex : Type u}
    (relation : Vertex → Vertex → Prop) : Vertex → Vertex → Prop
  | refl (vertex : Vertex) : Reachable relation vertex vertex
  | tail {source middle target : Vertex} :
      Reachable relation source middle →
      relation middle target →
      Reachable relation source target

/-- Reachability is preserved when every edge of one relation is an edge
of another relation. -/
theorem reachable_mono
    {Vertex : Type u}
    {left right : Vertex → Vertex → Prop}
    (hRelation : ∀ {source target}, left source target → right source target)
    {source target : Vertex}
    (hPath : Reachable left source target) :
    Reachable right source target := by
  induction hPath with
  | refl vertex =>
      exact Reachable.refl vertex
  | tail hPrefix hEdge ih =>
      exact Reachable.tail ih (hRelation hEdge)

/-- A relation's reachability closure from a source set. -/
def reachabilityClosure
    {Vertex : Type u}
    (relation : Vertex → Vertex → Prop)
    (sources : Set Vertex) : Set Vertex :=
  { target | ∃ source, source ∈ sources ∧ Reachable relation source target }

/-- Reachability closure is monotone when its underlying relation grows. -/
theorem reachabilityClosure_mono_relation
    {Vertex : Type u}
    {left right : Vertex → Vertex → Prop}
    (hRelation : ∀ {source target}, left source target → right source target)
    (sources : Set Vertex) :
    reachabilityClosure left sources ⊆ reachabilityClosure right sources := by
  intro target hTarget
  rcases hTarget with ⟨source, hSource, hPath⟩
  exact ⟨source, hSource, reachable_mono hRelation hPath⟩

/-- A set is forward closed when it contains every direct successor of
each of its members. -/
def ForwardClosed {Vertex : Type u}
    (relation : Vertex → Vertex → Prop) (candidate : Set Vertex) : Prop :=
  ∀ ⦃source target⦄, source ∈ candidate →
    relation source target → target ∈ candidate

/-- Every vertex reachable from a member of a forward-closed set remains
in that set. -/
theorem reachable_preserves_forward_closed
    {Vertex : Type u}
    {relation : Vertex → Vertex → Prop}
    {candidate : Set Vertex}
    (hClosed : ForwardClosed relation candidate) :
    ∀ {source target}, Reachable relation source target →
      source ∈ candidate → target ∈ candidate := by
  intro source target hPath
  induction hPath with
  | refl vertex =>
      intro hMember
      exact hMember
  | tail hPrefix hEdge ih =>
      intro hMember
      exact hClosed (ih hMember) hEdge

/-- The conservative inspection set contains every requested source and
all vertices reachable through registered derivation dependencies. -/
def inspectionClosure
    {Vertex : Type u} {Activity : Type v} [DecidableEq Vertex]
    (edges : Set (DerivationHyperedge Vertex Activity))
    (sources : Set Vertex) : Set Vertex :=
  reachabilityClosure (directDependency edges) sources

/-- Every requested source belongs to its inspection closure. -/
theorem sources_subset_inspectionClosure
    {Vertex : Type u} {Activity : Type v} [DecidableEq Vertex]
    (edges : Set (DerivationHyperedge Vertex Activity))
    (sources : Set Vertex) :
    sources ⊆ inspectionClosure edges sources := by
  intro source hSource
  exact ⟨source, hSource, Reachable.refl source⟩

/-- Inspection closure is forward closed under the registered dependency
relation. -/
theorem inspectionClosure_forward_closed
    {Vertex : Type u} {Activity : Type v} [DecidableEq Vertex]
    (edges : Set (DerivationHyperedge Vertex Activity))
    (sources : Set Vertex) :
    ForwardClosed (directDependency edges) (inspectionClosure edges sources) := by
  intro source target hSource hEdge
  rcases hSource with ⟨origin, hOrigin, hPath⟩
  exact ⟨origin, hOrigin, Reachable.tail hPath hEdge⟩

/-- The inspection closure is contained in every forward-closed set
that contains the requested sources. -/
theorem inspectionClosure_least
    {Vertex : Type u} {Activity : Type v} [DecidableEq Vertex]
    (edges : Set (DerivationHyperedge Vertex Activity))
    (sources candidate : Set Vertex)
    (hSources : sources ⊆ candidate)
    (hClosed : ForwardClosed (directDependency edges) candidate) :
    inspectionClosure edges sources ⊆ candidate := by
  intro target hTarget
  rcases hTarget with ⟨source, hSource, hPath⟩
  exact reachable_preserves_forward_closed hClosed hPath (hSources hSource)

/-- Inspection closure is monotone in the requested source set. -/
theorem inspectionClosure_mono_sources
    {Vertex : Type u} {Activity : Type v} [DecidableEq Vertex]
    (edges : Set (DerivationHyperedge Vertex Activity))
    {sources₁ sources₂ : Set Vertex}
    (hSources : sources₁ ⊆ sources₂) :
    inspectionClosure edges sources₁ ⊆ inspectionClosure edges sources₂ := by
  intro target hTarget
  rcases hTarget with ⟨source, hSource, hPath⟩
  exact ⟨source, hSources hSource, hPath⟩

/-- Inspection closure is monotone in the registered hyperedge set. -/
theorem inspectionClosure_mono_edges
    {Vertex : Type u} {Activity : Type v} [DecidableEq Vertex]
    {edges₁ edges₂ : Set (DerivationHyperedge Vertex Activity)}
    (hEdges : edges₁ ⊆ edges₂)
    (sources : Set Vertex) :
    inspectionClosure edges₁ sources ⊆ inspectionClosure edges₂ sources := by
  change reachabilityClosure (directDependency edges₁) sources ⊆
    reachabilityClosure (directDependency edges₂) sources
  exact reachabilityClosure_mono_relation
    (by
      intro source target hDependency
      rcases hDependency with ⟨edge, hEdge, hInput, hOutput⟩
      exact ⟨edge, hEdges hEdge, hInput, hOutput⟩)
    sources

/-- A closure generated by a relation is idempotent: closing an already
closed set adds no new vertices. -/
theorem inspectionClosure_idempotent
    {Vertex : Type u} {Activity : Type v} [DecidableEq Vertex]
    (edges : Set (DerivationHyperedge Vertex Activity))
    (sources : Set Vertex) :
    inspectionClosure edges (inspectionClosure edges sources) =
      inspectionClosure edges sources := by
  apply Set.Subset.antisymm
  · exact inspectionClosure_least edges
      (inspectionClosure edges sources)
      (inspectionClosure edges sources)
      (fun _ h => h)
      (inspectionClosure_forward_closed edges (inspectionClosure edges sources))
  · exact sources_subset_inspectionClosure edges (inspectionClosure edges sources)

end RAIA
