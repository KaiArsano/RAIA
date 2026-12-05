import Mathlib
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

/-- A pure expression language whose module reads are explicit.
    The shared coordinate is represented separately from module coordinates. -/
inductive Computation (Core Module Output : Type u) (n : Nat) where
  | literal : Output → Computation Core Module Output n
  | shared : (Core → Output) → Computation Core Module Output n
  | module : Fin n → (Module → Output) → Computation Core Module Output n
  | binary :
      (Output → Output → Output) →
      Computation Core Module Output n →
      Computation Core Module Output n →
      Computation Core Module Output n

/-- Syntactic module-dependency set, expressed as a predicate. -/
def dependsOn
    {Core Module Output : Type u} {n : Nat} :
    Computation Core Module Output n → Fin n → Prop
  | .literal _, _ => False
  | .shared _, _ => False
  | .module selected _, index => selected = index
  | .binary _ left right, index =>
      dependsOn left index ∨ dependsOn right index

/-- Evaluate a pure computation against the explicit modular state. -/
def evaluate
    {Core Module Output : Type u} {n : Nat}
    (state : ModularState Core Module n) :
    Computation Core Module Output n → Output
  | .literal output => output
  | .shared project => project state.shared
  | .module selected project => project (state.modules selected)
  | .binary combine left right =>
      combine (evaluate state left) (evaluate state right)

/-- If an expression has no syntactic read of a module coordinate, changing
    only that coordinate cannot change the expression's output. -/
theorem evaluate_invariant_when_module_absent
    {Core Module Output : Type u} {n : Nat}
    (state : ModularState Core Module n)
    (index : Fin n)
    (value : Module)
    (expression : Computation Core Module Output n)
    (hAbsent : ¬ dependsOn expression index) :
    evaluate (updateModule state index value) expression =
      evaluate state expression := by
  induction expression with
  | literal output =>
      rfl
  | shared project =>
      rfl
  | module selected project =>
      have hDifferent : selected ≠ index := by
        simpa [dependsOn] using hAbsent
      simp [evaluate, updateModule, hDifferent]
  | binary combine left right ihLeft ihRight =>
      have hLeft : ¬ dependsOn left index := by
        intro h
        exact hAbsent (Or.inl h)
      have hRight : ¬ dependsOn right index := by
        intro h
        exact hAbsent (Or.inr h)
      simp [evaluate, ihLeft hLeft, ihRight hRight]

/-- A program is structurally separated from a module on a declared input domain
    when no expression selected for that domain reads the module. -/
def SeparatedOn
    {Input Core Module Output : Type u} {n : Nat}
    (program : Input → Computation Core Module Output n)
    (domain : Input → Prop)
    (index : Fin n) : Prop :=
  ∀ input, domain input → ¬ dependsOn (program input) index

/-- Structural separation implies exact output invariance on the declared domain. -/
theorem task_outputs_invariant_when_module_absent
    {Input Core Module Output : Type u} {n : Nat}
    (state : ModularState Core Module n)
    (index : Fin n)
    (value : Module)
    (program : Input → Computation Core Module Output n)
    (domain : Input → Prop)
    (hSeparated : SeparatedOn program domain index) :
    ∀ input, domain input →
      evaluate (updateModule state index value) (program input) =
        evaluate state (program input) := by
  intro input hDomain
  exact evaluate_invariant_when_module_absent
    state index value (program input) (hSeparated input hDomain)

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



/-- Full extensional non-interference on a task domain. -/
def ExactInvariantOn
    {Input Core Module Output : Type u} {n : Nat}
    (program : Input → Computation Core Module Output n)
    (domain : Input → Prop)
    (index : Fin n) : Prop :=
  ∀ state value input, domain input →
    evaluate (updateModule state index value) (program input) =
      evaluate state (program input)

/-- Exact non-interference is equivalent to the absence of a counterexample
    witness on the declared task domain. -/
theorem exactInvariantOn_iff_noCounterexample
    {Input Core Module Output : Type u} {n : Nat}
    (program : Input → Computation Core Module Output n)
    (domain : Input → Prop)
    (index : Fin n) :
    ExactInvariantOn program domain index ↔
      ¬ ∃ (state : ModularState Core Module n) (value : Module) (input : Input),
        domain input ∧
        evaluate (updateModule state index value) (program input) ≠
          evaluate state (program input) := by
  constructor
  · intro hInvariant hWitness
    rcases hWitness with ⟨state, value, input, hDomain, hDifferent⟩
    exact hDifferent (hInvariant state value input hDomain)
  · intro hNoWitness state value input hDomain
    by_contra hDifferent
    exact hNoWitness ⟨state, value, input, hDomain, hDifferent⟩

/-- A single explicit witness disproves exact non-interference on the domain. -/
theorem counterexample_witness_refutes_exactInvariantOn
    {Input Core Module Output : Type u} {n : Nat}
    (program : Input → Computation Core Module Output n)
    (domain : Input → Prop)
    (index : Fin n)
    (state : ModularState Core Module n)
    (value : Module)
    (input : Input)
    (hDomain : domain input)
    (hDifferent :
      evaluate (updateModule state index value) (program input) ≠
        evaluate state (program input)) :
    ¬ ExactInvariantOn program domain index := by
  intro hInvariant
  exact hDifferent (hInvariant state value input hDomain)


end RAIA.Phase01

namespace RAIA.Phase02

universe u

open RAIA.Phase00

/-- A derivation hyperedge consumes a finite nonempty set of artifacts and produces one artifact.
    Empty-input generation is represented as a source artifact, not as a derivation edge. -/
structure ProvenanceHyperedge (Artifact : Type u) where
  inputs : FiniteArtifactSet Artifact
  inputsNonempty : ∃ artifact, inputs.contains artifact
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

/-- Reachability is transitive. -/
theorem reachable_transitive
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    {source middle target : Artifact}
    (first : Reachable graph source middle)
    (second : Reachable graph middle target) :
    Reachable graph source target := by
  induction first generalizing target with
  | refl artifact =>
      exact second
  | step hEdge hPath ih =>
      exact Reachable.step hEdge (ih second)

/-- The registered revocation inspection closure of an arbitrary source predicate. -/
def InClosure
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop)
    (target : Artifact) : Prop :=
  ∃ source, sources source ∧ Reachable graph source target

/-- Every requested source belongs to its own reflexive closure. -/
theorem source_mem_closure
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop)
    {source : Artifact}
    (hSource : sources source) :
    InClosure graph sources source := by
  exact ⟨source, hSource, Reachable.refl source⟩

/-- The registered closure is forward closed under direct dependencies. -/
theorem closure_forward_closed
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop)
    {source target : Artifact}
    (hSource : InClosure graph sources source)
    (hEdge : DirectDependency graph source target) :
    InClosure graph sources target := by
  rcases hSource with ⟨root, hRoot, hPath⟩
  exact ⟨root, hRoot,
    reachable_transitive graph hPath (Reachable.step hEdge (Reachable.refl target))⟩

/-- Least-closed-superset theorem:
    every forward-closed predicate containing the sources contains the
    registered reachability closure. -/
theorem closure_is_least_forward_closed
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop)
    (candidate : Artifact → Prop)
    (hContainsSources : ∀ artifact, sources artifact → candidate artifact)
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

/-- Closure is monotone in its source predicate. -/
theorem closure_monotone
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources largerSources : Artifact → Prop)
    (hSubset : ∀ artifact, sources artifact → largerSources artifact) :
    ∀ target, InClosure graph sources target →
      InClosure graph largerSources target := by
  intro target hClosure
  rcases hClosure with ⟨source, hSource, hPath⟩
  exact ⟨source, hSubset source hSource, hPath⟩

/-- Taking the registered dependency closure twice is equivalent to taking it once. -/
theorem closure_idempotent
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop) :
    ∀ target,
      InClosure graph (fun artifact => InClosure graph sources artifact) target
        ↔ InClosure graph sources target := by
  intro target
  constructor
  · rintro ⟨middle, hMiddle, hMiddleTarget⟩
    rcases hMiddle with ⟨root, hRoot, hRootMiddle⟩
    exact ⟨root, hRoot, reachable_transitive graph hRootMiddle hMiddleTarget⟩
  · rintro ⟨root, hRoot, hRootTarget⟩
    exact ⟨target, ⟨root, hRoot, hRootTarget⟩, Reachable.refl target⟩

/-- Reachability under an independently specified dependency relation. -/
inductive ReachableBy
    {Artifact : Type u}
    (dependency : Artifact → Artifact → Prop) :
    Artifact → Artifact → Prop where
  | refl (artifact : Artifact) : ReachableBy dependency artifact artifact
  | step {source middle target : Artifact} :
      dependency source middle →
      ReachableBy dependency middle target →
      ReachableBy dependency source target

/-- Closure under an independently specified dependency relation. -/
def ActualClosure
    {Artifact : Type u}
    (dependency : Artifact → Artifact → Prop)
    (sources : Artifact → Prop)
    (target : Artifact) : Prop :=
  ∃ source, sources source ∧ ReachableBy dependency source target

/-- Edge soundness lifts from direct edges to all registered paths and their closures. -/
theorem registered_path_sound
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (actualDependency : Artifact → Artifact → Prop)
    (hEdgeSound :
      ∀ source target, DirectDependency graph source target →
        actualDependency source target) :
    ∀ {source target},
      Reachable graph source target →
        ReachableBy actualDependency source target := by
  intro source target path
  induction path with
  | refl artifact =>
      exact ReachableBy.refl artifact
  | step hEdge hRest ih =>
      exact ReachableBy.step (hEdgeSound _ _ hEdge) ih

/-- Edge coverage completeness lifts from direct edges to all actual paths and closures. -/
theorem actual_path_covered
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (actualDependency : Artifact → Artifact → Prop)
    (hCoverage :
      ∀ source target, actualDependency source target →
        DirectDependency graph source target) :
    ∀ {source target},
      ReachableBy actualDependency source target →
        Reachable graph source target := by
  intro source target path
  induction path with
  | refl artifact =>
      exact Reachable.refl artifact
  | step hEdge hRest ih =>
      exact Reachable.step (hCoverage _ _ hEdge) ih

/-- If every registered edge is sound, registered closure is contained in actual closure. -/
theorem registered_closure_sound
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop)
    (actualDependency : Artifact → Artifact → Prop)
    (hEdgeSound :
      ∀ source target, DirectDependency graph source target →
        actualDependency source target) :
    ∀ target,
      InClosure graph sources target →
        ActualClosure actualDependency sources target := by
  intro target hClosure
  rcases hClosure with ⟨source, hSource, path⟩
  exact ⟨source, hSource, registered_path_sound graph actualDependency hEdgeSound path⟩

/-- If every actual direct dependency is covered, actual closure is contained
    in the registered closure. -/
theorem actual_closure_covered
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop)
    (actualDependency : Artifact → Artifact → Prop)
    (hCoverage :
      ∀ source target, actualDependency source target →
        DirectDependency graph source target) :
    ∀ target,
      ActualClosure actualDependency sources target →
        InClosure graph sources target := by
  intro target hClosure
  rcases hClosure with ⟨source, hSource, path⟩
  exact ⟨source, hSource, actual_path_covered graph actualDependency hCoverage path⟩

/-- Exact registered/actual closure equality follows from both edge soundness
    and direct-edge coverage completeness. -/
theorem registered_closure_matches_actual
    {Artifact : Type u}
    (graph : ProvenanceGraph Artifact)
    (sources : Artifact → Prop)
    (actualDependency : Artifact → Artifact → Prop)
    (hEdgeSound :
      ∀ source target, DirectDependency graph source target →
        actualDependency source target)
    (hCoverage :
      ∀ source target, actualDependency source target →
        DirectDependency graph source target) :
    ∀ target,
      InClosure graph sources target
        ↔ ActualClosure actualDependency sources target := by
  intro target
  constructor
  · exact registered_closure_sound graph sources actualDependency hEdgeSound target
  · exact actual_closure_covered graph sources actualDependency hCoverage target



/-- Reachability is monotone under inclusion of direct-dependency relations. -/
theorem reachableBy_mono
    {Artifact : Type u}
    (small large : Artifact → Artifact → Prop)
    (hRelationSubset :
      ∀ source target, small source target → large source target) :
    ∀ {source target},
      ReachableBy small source target →
      ReachableBy large source target := by
  intro source target path
  induction path with
  | refl artifact =>
      exact ReachableBy.refl artifact
  | step hEdge hRest ih =>
      exact ReachableBy.step (hRelationSubset _ _ hEdge) ih

/-- Closure is monotone when the direct-dependency relation is enlarged. -/
theorem actualClosure_mono_in_dependency
    {Artifact : Type u}
    (small large : Artifact → Artifact → Prop)
    (sources : Artifact → Prop)
    (hRelationSubset :
      ∀ source target, small source target → large source target) :
    ∀ target,
      ActualClosure small sources target →
      ActualClosure large sources target := by
  intro target hClosure
  rcases hClosure with ⟨source, hSource, hPath⟩
  exact ⟨source, hSource, reachableBy_mono small large hRelationSubset hPath⟩


end RAIA.Phase02
