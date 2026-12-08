/-!
# Finite-DAG residual propagation

A natural-number topological order turns every predecessor relation into
a sum over indices smaller than the target. The theorem proves comparison
with any inductively valid majorant. Contraction and fixed-point hypotheses
are separate from this acyclic propagation result.
-/

import Mathlib
import RAIA.State

set_option autoImplicit false

open scoped BigOperators

namespace RAIA

universe u

/-- Comparison theorem for a finite-DAG residual recurrence. Every
predecessor has strictly smaller natural rank, so strong induction
propagates a valid majorant through the graph. -/
theorem dag_residual_le_majorant
    (residual localError : Nat → ℝ)
    (weight : Nat → Nat → ℝ)
    (majorant : Nat → ℝ)
    (hWeightNonnegative : ∀ source target, 0 ≤ weight source target)
    (hResidualRecurrence : ∀ target,
      residual target ≤ localError target +
        (∑ source ∈ Finset.range target,
          weight source target * residual source))
    (hMajorantRecurrence : ∀ target,
      localError target +
        (∑ source ∈ Finset.range target,
          weight source target * majorant source) ≤ majorant target) :
    ∀ target, residual target ≤ majorant target := by
  intro target
  induction target using Nat.strong_induction_on with
  | h target ih =>
      calc
        residual target ≤ localError target +
            (∑ source ∈ Finset.range target,
              weight source target * residual source) :=
          hResidualRecurrence target
        _ ≤ localError target +
            (∑ source ∈ Finset.range target,
              weight source target * majorant source) := by
          apply add_le_add_left
          apply Finset.sum_le_sum
          intro source hSource
          exact mul_le_mul_of_nonneg_left
            (ih source (Finset.mem_range.mp hSource))
            (hWeightNonnegative source target)
        _ ≤ majorant target := hMajorantRecurrence target

/-- A dependency path in a relation with strictly increasing natural rank
cannot return to its starting vertex. -/
theorem no_cycle_of_strict_topological_rank
    {Vertex : Type u}
    (rank : Vertex → Nat)
    (edge : Vertex → Vertex → Prop)
    (hRank : ∀ ⦃source target⦄, edge source target →
      rank source < rank target) :
    ∀ vertex, ¬ DependencyPath edge vertex vertex := by
  intro vertex hCycle
  have hStrict : rank vertex < rank vertex := by
    induction hCycle with
    | single hEdge =>
        exact hRank hEdge
    | cons hEdge hRest ih =>
        exact Nat.lt_trans (hRank hEdge) ih
  exact Nat.lt_irrefl _ hStrict

end RAIA
