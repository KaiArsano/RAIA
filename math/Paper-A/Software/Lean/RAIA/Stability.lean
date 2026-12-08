/-!
# Dobrushin-style routing stability

The Dobrushin coefficient premise is kept explicit: this file proves the
finite-horizon propagation of a one-step contraction plus an additive
model/observation perturbation. It does not claim to derive the coefficient
from a particular Markov kernel.
-/

import Mathlib

set_option autoImplicit false

namespace RAIA

universe u

/-- A one-step routing operator with contraction coefficient kappa. -/
structure DobrushinBound {Belief : Type u}
    [PseudoMetricSpace Belief]
    (route : Belief → Belief) (kappa : ℝ) : Prop where
  coefficient_nonnegative : 0 ≤ kappa
  contracts : ∀ left right,
    dist (route left) (route right) ≤ kappa * dist left right

/-- One routing step with an additive perturbation is bounded by the
contractive propagation of the previous discrepancy plus the new error. -/
theorem routing_step_bound
    {Belief : Type u} [PseudoMetricSpace Belief]
    (route : Belief → Belief) (kappa error : ℝ)
    (hDobrushin : DobrushinBound route kappa)
    (left right perturbedRight : Belief)
    (hPerturbation : dist (route right) perturbedRight ≤ error) :
    dist (route left) perturbedRight ≤
      kappa * dist left right + error := by
  calc
    dist (route left) perturbedRight
        ≤ dist (route left) (route right) +
            dist (route right) perturbedRight :=
          dist_triangle _ _ _
    _ ≤ kappa * dist left right + error :=
      add_le_add (hDobrushin.contracts left right) hPerturbation

/-- The scalar recurrence induced by repeated routing contractions and
per-stage perturbations. -/
def routingErrorBound (kappa initial : ℝ) (error : Nat → ℝ) : Nat → ℝ
  | 0 => initial
  | n + 1 => kappa * routingErrorBound kappa initial error n + error n

/-- Finite-horizon routing perturbations are bounded by the recurrence
obtained by iterating the one-step Dobrushin inequality. -/
theorem finite_horizon_routing_bound
    {Belief : Type u} [PseudoMetricSpace Belief]
    (left right : Nat → Belief)
    (kappa initial : ℝ) (error : Nat → ℝ)
    (hkappa : 0 ≤ kappa)
    (hInitial : dist (left 0) (right 0) ≤ initial)
    (hStep : ∀ n,
      dist (left (n + 1)) (right (n + 1)) ≤
        kappa * dist (left n) (right n) + error n) :
    ∀ n, dist (left n) (right n) ≤
      routingErrorBound kappa initial error n := by
  intro n
  induction n with
  | zero =>
      simpa [routingErrorBound] using hInitial
  | succ n ih =>
      calc
        dist (left (n + 1)) (right (n + 1))
            ≤ kappa * dist (left n) (right n) + error n := hStep n
        _ ≤ kappa * routingErrorBound kappa initial error n + error n :=
          add_le_add (mul_le_mul_of_nonneg_left ih hkappa) le_rfl
        _ = routingErrorBound kappa initial error (n + 1) := rfl

end RAIA
