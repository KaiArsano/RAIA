/-!
# Modular state and structural non-interference

A small pure expression language makes the paper's dependency-exclusion
proposition explicit. Only module reads contribute to the dependency set;
literals and shared-state reads are independent of module coordinates.
-/

import Mathlib
import RAIA.State

set_option autoImplicit false

namespace RAIA

/-- A core value together with a finite family of module coordinates. -/
structure ModularState (n : Nat) where
  shared : Nat
  modules : Fin n → Nat

/-- Replace exactly one module coordinate, leaving the shared value and all
other module coordinates unchanged. -/
def ModularState.replaceModule {n : Nat}
    (state : ModularState n) (index : Fin n) (value : Nat) : ModularState n :=
  { state with
    modules := fun j => if j = index then value else state.modules j }

/-- A pure expression with literals, shared reads, module reads, and addition. -/
inductive PureExpr (n : Nat) where
  | literal : Nat → PureExpr n
  | sharedRead : PureExpr n
  | moduleRead : Fin n → PureExpr n
  | add : PureExpr n → PureExpr n → PureExpr n

/-- The set of module coordinates syntactically read by an expression. -/
def PureExpr.dependencies {n : Nat} : PureExpr n → Finset (Fin n)
  | .literal _ => ∅
  | .sharedRead => ∅
  | .moduleRead index => {index}
  | .add left right => left.dependencies ∪ right.dependencies

/-- Evaluate a pure expression in a modular state. -/
def PureExpr.evaluate {n : Nat} : PureExpr n → ModularState n → Nat
  | .literal value, _ => value
  | .sharedRead, state => state.shared
  | .moduleRead index, state => state.modules index
  | .add left right, state =>
      left.evaluate state + right.evaluate state

/-- An expression that does not read module index is invariant under
replacement of that module coordinate. -/
theorem PureExpr.evaluate_replace_of_not_mem
    {n : Nat} (expression : PureExpr n)
    (state : ModularState n) (index : Fin n) (value : Nat)
    (hIndependent : index ∉ expression.dependencies) :
    expression.evaluate state =
      expression.evaluate (state.replaceModule index value) := by
  induction expression with
  | literal _ =>
      rfl
  | sharedRead =>
      rfl
  | moduleRead moduleIndex =>
      have hNe : index ≠ moduleIndex := by
        simpa [PureExpr.dependencies] using hIndependent
      simp [PureExpr.evaluate, ModularState.replaceModule, Ne.symm hNe]
  | add left right ihLeft ihRight =>
      have hLeft : index ∉ left.dependencies := by
        intro hMember
        exact hIndependent (Finset.mem_union.mpr (Or.inl hMember))
      have hRight : index ∉ right.dependencies := by
        intro hMember
        exact hIndependent (Finset.mem_union.mpr (Or.inr hMember))
      simp [PureExpr.evaluate, ihLeft hLeft, ihRight hRight]

/-- A two-module witness used to check that the expression language has
nonempty states and nontrivial module reads. -/
def twoModuleWitness : ModularState 2 :=
  { shared := 7
    modules := fun i => if i.val = 0 then 3 else 5 }

/-- The witness's expression reads exactly its first module coordinate. -/
example :
    (PureExpr.add (PureExpr.moduleRead (0 : Fin 2))
      (PureExpr.sharedRead : PureExpr 2)).dependencies =
      ({0} : Finset (Fin 2)) := by
  simp [PureExpr.dependencies]

end RAIA
