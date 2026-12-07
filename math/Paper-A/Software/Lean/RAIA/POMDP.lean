/-!
# Finite POMDP filtering

This module formalizes finite transition and joint observation/outcome
kernels, normalized beliefs, and the Bayes update from equation (21).
A posterior is defined only when the observed evidence has positive
predictive mass. The probabilistic factorization assumptions in the paper
remain the semantic premises for interpreting these kernels as a conditional
law; this file proves the finite normalization facts for the resulting update.
-/

import Mathlib

set_option autoImplicit false

open scoped BigOperators

namespace RAIA

universe u v w x

/-- A finite probability belief on the state space of a finite model. -/
structure FiniteBelief (State : Type u)
    [Fintype State] [DecidableEq State] where
  /-- Probability mass assigned to each state. -/
  mass : State → ℝ
  /-- Every state has nonnegative mass. -/
  mass_nonnegative : ∀ state, 0 ≤ mass state
  /-- The belief assigns total mass one. -/
  mass_sum_one : ∑ state : State, mass state = 1

/-- A finite POMDP model with a state transition kernel and a joint
observation/outcome evidence kernel. -/
structure FinitePOMDP
    (State : Type u) (Action : Type v)
    (Observation : Type w) (Outcome : Type x)
    [Fintype State] [DecidableEq State]
    [Fintype Action] [DecidableEq Action]
    [Fintype Observation] [DecidableEq Observation]
    [Fintype Outcome] [DecidableEq Outcome] where
  /-- One-step transition probabilities. -/
  transition : State → Action → State → ℝ
  /-- Transition probabilities are nonnegative. -/
  transition_nonnegative : ∀ state action nextState,
    0 ≤ transition state action nextState
  /-- Each transition row is normalized. -/
  transition_sum_one : ∀ state action,
    ∑ nextState : State, transition state action nextState = 1
  /-- Joint likelihood of the next observation and outcome. -/
  evidence : State → State → Action → Observation → Outcome → ℝ
  /-- Joint evidence probabilities are nonnegative. -/
  evidence_nonnegative : ∀ state nextState action observation outcome,
    0 ≤ evidence state nextState action observation outcome
  /-- The observation/outcome pair is normalized jointly. -/
  evidence_sum_one : ∀ state nextState action,
    ∑ observation : Observation,
      ∑ outcome : Outcome,
        evidence state nextState action observation outcome = 1

namespace FinitePOMDP

variable {State : Type u} {Action : Type v}
  {Observation : Type w} {Outcome : Type x}
variable [Fintype State] [DecidableEq State]
  [Fintype Action] [DecidableEq Action]
  [Fintype Observation] [DecidableEq Observation]
  [Fintype Outcome] [DecidableEq Outcome]

/-- Joint mass of the next state and the observed evidence pair,
marginalized over the previous belief state. -/
def predictiveWeight
    (model : FinitePOMDP State Action Observation Outcome)
    (prior : FiniteBelief State)
    (action : Action) (observation : Observation) (outcome : Outcome)
    (nextState : State) : ℝ :=
  ∑ state : State,
    prior.mass state * model.transition state action nextState *
      model.evidence state nextState action observation outcome

/-- Predictive probability of the observed observation/outcome pair. -/
def predictiveEvidenceMass
    (model : FinitePOMDP State Action Observation Outcome)
    (prior : FiniteBelief State)
    (action : Action) (observation : Observation) (outcome : Outcome) : ℝ :=
  ∑ nextState : State,
    model.predictiveWeight prior action observation outcome nextState

/-- Bayes' posterior belief after a positive-probability observation/outcome
pair. The positivity proof prevents division by zero. -/
def bayesPosterior
    (model : FinitePOMDP State Action Observation Outcome)
    (prior : FiniteBelief State)
    (action : Action) (observation : Observation) (outcome : Outcome)
    (hPositiveEvidence :
      0 < model.predictiveEvidenceMass prior action observation outcome) :
    State → ℝ :=
  fun nextState =>
    model.predictiveWeight prior action observation outcome nextState /
      model.predictiveEvidenceMass prior action observation outcome

/-- Every predictive next-state weight is nonnegative. -/
theorem predictiveWeight_nonnegative
    (model : FinitePOMDP State Action Observation Outcome)
    (prior : FiniteBelief State)
    (action : Action) (observation : Observation) (outcome : Outcome)
    (nextState : State) :
    0 ≤ model.predictiveWeight prior action observation outcome nextState := by
  unfold predictiveWeight
  apply Finset.sum_nonneg
  intro state _
  exact mul_nonneg
    (mul_nonneg (prior.mass_nonnegative state)
      (model.transition_nonnegative state action nextState))
    (model.evidence_nonnegative state nextState action observation outcome)

/-- The posterior is nonnegative whenever the evidence has positive mass. -/
theorem bayesPosterior_nonnegative
    (model : FinitePOMDP State Action Observation Outcome)
    (prior : FiniteBelief State)
    (action : Action) (observation : Observation) (outcome : Outcome)
    (hPositiveEvidence :
      0 < model.predictiveEvidenceMass prior action observation outcome)
    (nextState : State) :
    0 ≤ model.bayesPosterior prior action observation outcome
      hPositiveEvidence nextState := by
  unfold bayesPosterior
  exact div_nonneg
    (model.predictiveWeight_nonnegative prior action observation outcome nextState)
    (le_of_lt hPositiveEvidence)

/-- The posterior masses sum to one when the observed evidence has
positive predictive mass. -/
theorem bayesPosterior_sum_one
    (model : FinitePOMDP State Action Observation Outcome)
    (prior : FiniteBelief State)
    (action : Action) (observation : Observation) (outcome : Outcome)
    (hPositiveEvidence :
      0 < model.predictiveEvidenceMass prior action observation outcome) :
    ∑ nextState : State,
      model.bayesPosterior prior action observation outcome
        hPositiveEvidence nextState = 1 := by
  unfold bayesPosterior
  rw [← Finset.sum_div]
  unfold predictiveEvidenceMass
  exact div_self (ne_of_gt hPositiveEvidence)

end FinitePOMDP

/-- A one-state model witnesses that the finite POMDP structure is inhabited. -/
def unitPOMDP : FinitePOMDP Unit Unit Unit Unit where
  transition := fun _ _ _ => 1
  transition_nonnegative := by
    intro state action nextState
    norm_num
  transition_sum_one := by
    intro state action
    simp
  evidence := fun _ _ _ _ _ => 1
  evidence_nonnegative := by
    intro state nextState action observation outcome
    norm_num
  evidence_sum_one := by
    intro state nextState action
    simp

/-- A one-state normalized belief witnesses that finite beliefs are inhabited. -/
def unitBelief : FiniteBelief Unit where
  mass := fun _ => 1
  mass_nonnegative := by
    intro state
    norm_num
  mass_sum_one := by
    simp

end RAIA
