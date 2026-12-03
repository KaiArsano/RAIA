import RAIA.Phase00

namespace RAIA.Phase01

universe u

/-- A parameter state with one shared coordinate and indexed module coordinates. -/
structure ModularState (Core Module : Type u) (n : Nat) where
  shared : Core
  modules : Fin n → Module

/-- Replace exactly one module coordinate, keeping shared state and all other
    coordinates syntactically fixed. -/
def updateModule
    {Core Module : Type u} {n : Nat}
    (state : ModularState Core Module n)
    (index : Fin n)
    (value : Module) : ModularState Core Module n :=
  { shared := state.shared
    modules := fun j => if j = index then value else state.modules j }

/-- A local module update leaves the shared coordinate unchanged. -/
theorem updateModule_preservesShared
    {Core Module : Type u} {n : Nat}
    (state : ModularState Core Module n)
    (index : Fin n)
    (value : Module) :
    (updateModule state index value).shared = state.shared := by
  rfl

/-- A local module update leaves every non-selected module coordinate unchanged. -/
theorem updateModule_preservesOther
    {Core Module : Type u} {n : Nat}
    (state : ModularState Core Module n)
    (index other : Fin n)
    (value : Module)
    (hOther : other ≠ index) :
    (updateModule state index value).modules other = state.modules other := by
  simp [updateModule, hOther]

/-- The selected coordinate is replaced by the requested value. -/
theorem updateModule_replacesSelected
    {Core Module : Type u} {n : Nat}
    (state : ModularState Core Module n)
    (index : Fin n)
    (value : Module) :
    (updateModule state index value).modules index = value := by
  simp [updateModule]

private def moduleZero : Fin 2 := ⟨0, by decide⟩
private def moduleOne : Fin 2 := ⟨1, by decide⟩

/-- A shared aggregator that reads both otherwise separate parameter coordinates. -/
private def sharedAggregate (state : ModularState Unit Nat 2) : Nat :=
  state.modules moduleZero + state.modules moduleOne

private def aggregateExample : ModularState Unit Nat 2 where
  shared := ()
  modules := fun index => if index = moduleZero then 1 else 4

/-- Counterexample: a coordinate-local update can still change a shared output.
    Thus update locality alone does not imply behavioral non-interference. -/
theorem coordinate_locality_does_not_imply_behavioral_isolation :
    sharedAggregate (updateModule aggregateExample moduleZero 2) ≠
      sharedAggregate aggregateExample := by
  decide

end RAIA.Phase01

namespace RAIA.Phase02

universe u

open RAIA.Phase00

/-- A derivation hyperedge consumes a finite set of artifacts and produces one artifact. -/
structure ProvenanceHyperedge (Artifact : Type u) where
  inputs : FiniteArtifactSet Artifact
  output : Artifact

/-- A finite list of derivation hyperedges over an artifact carrier. -/
structure ProvenanceGraph (Artifact : Type u) where
  edges : List (ProvenanceHyperedge Artifact)

/-- The conservative one-step dependency relation induced by a hyperedge:
    every declared input is a potential dependency of its output. -/
def DirectDependency
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (source target : Artifact) : Prop :=
  ∃ edge, edge ∈ graph.edges ∧
    edge.inputs.contains source ∧ edge.output = target

/-- Reflexive-transitive reachability through registered direct dependencies. -/
inductive Reachable
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact) :
    Artifact → Artifact → Prop where
  | refl (artifact : Artifact) : Reachable graph artifact artifact
  | step {source middle target : Artifact} :
      DirectDependency graph source middle →
      Reachable graph middle target →
      Reachable graph source target

/-- The registered revocation inspection closure of a finite source set. -/
def InClosure
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : FiniteArtifactSet Artifact)
    (target : Artifact) : Prop :=
  ∃ source, sources.contains source ∧ Reachable graph source target

/-- Every requested source belongs to its own reflexive closure. -/
theorem source_mem_closure
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : FiniteArtifactSet Artifact)
    {source : Artifact}
    (hSource : sources.contains source) :
    InClosure graph sources source := by
  exact ⟨source, hSource, Reachable.refl source⟩

/-- The registered closure is forward closed under direct dependencies. -/
theorem closure_forward_closed
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : FiniteArtifactSet Artifact)
    {source target : Artifact}
    (hSource : InClosure graph sources source)
    (hEdge : DirectDependency graph source target) :
    InClosure graph sources target := by
  rcases hSource with ⟨root, hRoot, hPath⟩
  exact ⟨root, hRoot, Reachable.step hEdge hPath⟩

/-- Least-closed-superset theorem:
    every forward-closed predicate containing the sources contains the
    registered reachability closure. -/
theorem closure_is_least_forward_closed
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : FiniteArtifactSet Artifact)
    (candidate : Artifact → Prop)
    (hContainsSources : ∀ artifact, sources.contains artifact → candidate artifact)
    (hForwardClosed :
      ∀ source target, candidate source →
        DirectDependency graph source target → candidate target) :
    ∀ target, InClosure graph sources target → candidate target := by
  intro target hTarget
  rcases hTarget with ⟨root, hRoot, hPath⟩
  have hPreservesPath :
      ∀ {source target : Artifact},
        Reachable graph source target →
        candidate source → candidate target := by
    intro source target path
    induction path with
    | refl artifact =>
        intro hCandidate
        exact hCandidate
    | step hEdge hRest ih =>
        intro hCandidate
        exact ih (hForwardClosed _ _ hCandidate hEdge)
  exact hPreservesPath hPath (hContainsSources root hRoot)

end RAIA.Phase02
