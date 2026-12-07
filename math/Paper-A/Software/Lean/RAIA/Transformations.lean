/-!
# Approximate transformation composition

The first theorem composes per-stage semantic error bounds using the
triangle inequality and the event-supremum normalization bound of one.
The second theorem records exact lineage preservation along a finite chain.
-/

import Mathlib
import RAIA.Bounds

set_option autoImplicit false

open scoped BigOperators

namespace RAIA

universe u v

/-- Uniform query-wise semantic error accumulates by at most the sum of
the per-stage errors, and is capped by the unit diameter of the distance. -/
theorem transformation_semantics_bound
    {Query : Type u} {Law : Type v} [PseudoMetricSpace Law]
    (queryLaw : Nat → Query → Law)
    (stepError : Nat → ℝ)
    (steps : Nat)
    (hStep : ∀ k, k < steps → ∀ query,
      dist (queryLaw k query) (queryLaw (k + 1) query) ≤ stepError k)
    (hUnitBound : ∀ query,
      dist (queryLaw steps query) (queryLaw 0 query) ≤ 1) :
    ∀ query,
      dist (queryLaw steps query) (queryLaw 0 query) ≤
        min 1 (∑ k ∈ Finset.range steps, stepError k) := by
  intro query
  have hAccumulated :
      dist (queryLaw 0 query) (queryLaw steps query) ≤
        ∑ k ∈ Finset.range steps, stepError k :=
    dist_le_sum_range (fun k => queryLaw k query) stepError steps
      (by
        intro k hk
        exact hStep k hk query)
  have hAccumulatedSymmetric :
      dist (queryLaw steps query) (queryLaw 0 query) ≤
        ∑ k ∈ Finset.range steps, stepError k := by
    calc
      dist (queryLaw steps query) (queryLaw 0 query)
          = dist (queryLaw 0 query) (queryLaw steps query) := dist_comm _ _
      _ ≤ ∑ k ∈ Finset.range steps, stepError k := hAccumulated
  exact le_min (hUnitBound query) hAccumulatedSymmetric

/-- Exact preservation at each adjacent stage implies preservation between
the first and last records in a finite transformation chain. -/
theorem lineage_preserved_along_chain
    {Lineage : Type u}
    (lineage : Nat → Lineage)
    (steps : Nat)
    (hStep : ∀ k, k < steps → lineage (k + 1) = lineage k) :
    lineage steps = lineage 0 := by
  induction steps with
  | zero =>
      rfl
  | succ steps ih =>
      have hPrevious : lineage steps = lineage 0 :=
        ih (by
          intro k hk
          exact hStep k (Nat.lt_trans hk (Nat.lt_succ_self steps)))
      exact (hStep steps (Nat.lt_succ_self steps)).trans hPrevious

end RAIA
