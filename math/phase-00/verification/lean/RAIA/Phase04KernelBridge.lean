module
public import Mathlib
public import RAIA.Phase04Superpopulation

@[expose] public section

namespace RAIA.Phase04.KernelBridge

open MeasureTheory ProbabilityTheory Real
open scoped ENNReal NNReal Topology

/-- One-step bridge: conditional Hoeffding bounds for a sampled unit and a
context-adaptive assignment residual combine through kernel composition.
The conditional centering, support and integrability premises are explicit.
This theorem is not the full infinite sequential process-to-filtration bridge. -/
theorem causal_one_step_increment_subgaussian
    {History Unit Assignment : Type*}
    [MeasurableSpace History] [MeasurableSpace Unit]
    [MeasurableSpace Assignment]
    (unitKernel : Kernel History Unit) [IsMarkovKernel unitKernel]
    (assignmentKernel : Kernel Unit Assignment) [IsMarkovKernel assignmentKernel]
    (historyMeasure : Measure History) [SFinite historyMeasure]
    (unitFluctuation : Unit → ℝ)
    (assignmentResidual : Unit × Assignment → ℝ)
    (unitLower unitUpper : History → ℝ)
    (residualLower residualUpper : Unit → ℝ)
    (cEta : ℝ≥0)
    (hUnitIntegrable : ∀ t : ℝ,
      Integrable (fun u ↦ exp (t * unitFluctuation u))
        (unitKernel ∘ₘ historyMeasure))
    (hUnitMeas : ∀ᵐ h ∂historyMeasure,
      AEMeasurable unitFluctuation (unitKernel h))
    (hUnitBounds : ∀ᵐ h ∂historyMeasure, ∀ᵐ u ∂unitKernel h,
      unitFluctuation u ∈ Set.Icc (unitLower h) (unitUpper h))
    (hUnitMean : ∀ᵐ h ∂historyMeasure,
      ∫ u, unitFluctuation u ∂unitKernel h = 0)
    (hUnitWidth : ∀ᵐ h ∂historyMeasure,
      ‖unitUpper h - unitLower h‖₊ ≤ 2)
    (hResidualIntegrable : ∀ t : ℝ,
      Integrable (fun p : Unit × Assignment ↦ exp (t * assignmentResidual p))
        (RAIA.Phase04.Superpopulation.sameUnitAssignmentKernel assignmentKernel ∘ₘ
          (unitKernel ∘ₘ historyMeasure)))
    (hResidualMeas : ∀ᵐ u ∂(unitKernel ∘ₘ historyMeasure),
      AEMeasurable assignmentResidual
        (RAIA.Phase04.Superpopulation.sameUnitAssignmentKernel assignmentKernel u))
    (hResidualBounds : ∀ᵐ u ∂(unitKernel ∘ₘ historyMeasure),
      ∀ᵐ p ∂RAIA.Phase04.Superpopulation.sameUnitAssignmentKernel assignmentKernel u,
        assignmentResidual p ∈ Set.Icc (residualLower u) (residualUpper u))
    (hResidualMean : ∀ᵐ u ∂(unitKernel ∘ₘ historyMeasure),
      ∫ p, assignmentResidual p
        ∂RAIA.Phase04.Superpopulation.sameUnitAssignmentKernel assignmentKernel u = 0)
    (hResidualWidth : ∀ᵐ u ∂(unitKernel ∘ₘ historyMeasure),
      ‖residualUpper u - residualLower u‖₊ ≤ cEta) :
    Kernel.HasSubgaussianMGF
      (fun p : Unit × (Unit × Assignment) ↦
        unitFluctuation p.1 + assignmentResidual p.2)
      (1 + (cEta / 2) ^ 2)
      (unitKernel ⊗ₖ Kernel.prodMkLeft History
        (RAIA.Phase04.Superpopulation.sameUnitAssignmentKernel assignmentKernel))
      historyMeasure := by
  have hUnit :
      Kernel.HasSubgaussianMGF unitFluctuation 1 unitKernel historyMeasure := by
    have h :=
      RAIA.Phase04.Superpopulation.kernel_bounded_centered_subgaussian
        unitKernel historyMeasure unitFluctuation unitLower unitUpper 2
        hUnitIntegrable hUnitMeas hUnitBounds hUnitMean hUnitWidth
    convert h using 1; norm_num
  have hResidual :
      Kernel.HasSubgaussianMGF assignmentResidual ((cEta / 2) ^ 2)
        (RAIA.Phase04.Superpopulation.sameUnitAssignmentKernel assignmentKernel)
        (unitKernel ∘ₘ historyMeasure) :=
    RAIA.Phase04.Superpopulation.kernel_bounded_centered_subgaussian
      (RAIA.Phase04.Superpopulation.sameUnitAssignmentKernel assignmentKernel)
      (unitKernel ∘ₘ historyMeasure)
      assignmentResidual residualLower residualUpper cEta
      hResidualIntegrable hResidualMeas hResidualBounds hResidualMean hResidualWidth
  exact RAIA.Phase04.Superpopulation.ht_increment_kernel_subgaussian
    unitKernel assignmentKernel historyMeasure unitFluctuation
    assignmentResidual 1 ((cEta / 2) ^ 2) hUnit hResidual

end RAIA.Phase04.KernelBridge
