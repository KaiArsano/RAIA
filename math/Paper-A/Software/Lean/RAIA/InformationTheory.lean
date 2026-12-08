/-!
# Finite-alphabet conditional information identities

This module isolates two algebraic identities used by the paper:
the finite-channel conditional rate-distortion variational form, and
the sequential conditional-mutual-information chain rule.

Conditional information values and the chain rule are explicit inputs.
This file proves the variational and sequential consequences; it does
not claim to derive Shannon entropy identities from raw probability
mass functions in this module.
-/

import Mathlib

set_option autoImplicit false

namespace RAIA

universe u

/-- A finite-channel rate-distortion specification. The channel type is
finite; conditionalInformation is the conditional mutual information
assigned to each channel by the underlying finite probability model. -/
structure FiniteRateDistortionProblem (Channel : Type u)
    [Fintype Channel] [DecidableEq Channel] where
  feasible : Channel → Prop
  distortion : Channel → ℝ
  conditionalInformation : Channel → ℝ
  exactReconstruction : Channel → Prop
  zeroDistortionImpliesExact : ∀ channel,
    feasible channel → distortion channel = 0 →
      exactReconstruction channel

/-- Channels feasible at a specified distortion level. -/
def rateDistortionFeasibleSet
    {Channel : Type u} [Fintype Channel] [DecidableEq Channel]
    (problem : FiniteRateDistortionProblem Channel)
    (distortionLevel : ℝ) : Set Channel :=
  {channel | problem.feasible channel ∧
    problem.distortion channel ≤ distortionLevel}

/-- Conditional rate-distortion function as the infimum of conditional
mutual information over all feasible finite channels. -/
def conditionalRateDistortion
    {Channel : Type u} [Fintype Channel] [DecidableEq Channel]
    (problem : FiniteRateDistortionProblem Channel)
    (distortionLevel : ℝ) : ℝ :=
  sInf (problem.conditionalInformation ''
    rateDistortionFeasibleSet problem distortionLevel)

/-- The finite conditional rate-distortion variational identity. -/
theorem conditional_rate_distortion_variational_identity
    {Channel : Type u} [Fintype Channel] [DecidableEq Channel]
    (problem : FiniteRateDistortionProblem Channel)
    (distortionLevel : ℝ) :
    conditionalRateDistortion problem distortionLevel =
      sInf (problem.conditionalInformation ''
        {channel | problem.feasible channel ∧
          problem.distortion channel ≤ distortionLevel}) := by
  rfl

/-- Zero distortion forces exact reconstruction under the declared
zero-distortion premise for the finite channel family. -/
theorem zero_distortion_implies_exact_reconstruction
    {Channel : Type u} [Fintype Channel] [DecidableEq Channel]
    (problem : FiniteRateDistortionProblem Channel)
    (channel : Channel)
    (hFeasible : problem.feasible channel)
    (hZeroDistortion : problem.distortion channel = 0) :
    problem.exactReconstruction channel :=
  problem.zeroDistortionImpliesExact channel hFeasible hZeroDistortion

/-- A conditional-information system with the standard chain rule as
an explicit premise. -/
structure ConditionalInformationSystem (Variable : Type u) where
  information : List Variable → List Variable → List Variable → ℝ
  emptyRightZero : ∀ target conditioning,
    information target [] conditioning = 0
  chainRule : ∀ target first rest conditioning,
    information target (first :: rest) conditioning =
      information target [first] conditioning +
        information target rest (first :: conditioning)

/-- Sequential expansion conditions each later information term on all
variables already revealed. -/
def sequentialConditionalInformation
    {Variable : Type u}
    (system : ConditionalInformationSystem Variable)
    (target conditioning : List Variable) :
    List Variable → ℝ
  | [] => 0
  | first :: rest =>
      system.information target [first] conditioning +
        sequentialConditionalInformation system target
          (first :: conditioning) rest

/-- The sequential conditional mutual-information identity follows by
induction from the one-step chain rule. -/
theorem sequential_conditional_information_identity
    {Variable : Type u}
    (system : ConditionalInformationSystem Variable)
    (target conditioning observed : List Variable) :
    system.information target observed conditioning =
      sequentialConditionalInformation system target conditioning observed := by
  induction observed generalizing conditioning with
  | nil =>
      simpa [sequentialConditionalInformation] using
        system.emptyRightZero target conditioning
  | cons first rest ih =>
      calc
        system.information target (first :: rest) conditioning =
            system.information target [first] conditioning +
              system.information target rest (first :: conditioning) :=
          system.chainRule target first rest conditioning
        _ = sequentialConditionalInformation system target conditioning
              (first :: rest) := by
          simp [sequentialConditionalInformation, ih (first :: conditioning)]

end RAIA
