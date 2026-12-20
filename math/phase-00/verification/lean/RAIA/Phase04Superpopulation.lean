module
public import Mathlib
public import RAIA.Phase04

@[expose] public section

/-!
# RAIA Phase 04: Lean formalization of superpopulation concentration

This supplement formalizes the concentration layer for the corrected
superpopulation Horvitz--Thompson result. It separates the unit-effect
fluctuation from the assignment residual, derives their sub-Gaussian
parameters from Hoeffding's lemma, composes their conditional laws without
an independence premise, proves finite-look Azuma--Hoeffding bounds, and
provides a countable error-spending theorem.

The sampling model is exposed through explicit Markov-kernel and filtration
premises. These premises are not inferred from observational data.
-/

namespace RAIA.Phase04.Superpopulation

open MeasureTheory ProbabilityTheory Real unitInterval
open scoped ENNReal NNReal Topology

/-- Bounded centered variables have sub-Gaussian proxy (width / 2)^2,
using Mathlib's convention mgf X t ≤ exp (proxy * t^2 / 2). -/
theorem bounded_centered_subgaussian
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (X : Ω → ℝ) (a b : ℝ)
    (hMeas : AEMeasurable X μ)
    (hBound : ∀ᵐ ω ∂μ, X ω ∈ Set.Icc a b)
    (hMean : ∫ ω, X ω ∂μ = 0) :
    HasSubgaussianMGF X ((‖b - a‖₊ / 2) ^ 2) μ :=
  ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero
    hMeas hBound hMean

/-- Kernel-valued Hoeffding lemma. The interval may depend on the state
being conditioned on, which is essential when the propensity depends on
the current pre-treatment context. -/
theorem kernel_bounded_centered_subgaussian
    {S Ω : Type*} [MeasurableSpace S] [MeasurableSpace Ω]
    (κ : Kernel S Ω) [IsMarkovKernel κ] (ν : Measure S)
    (X : Ω → ℝ) (a b : S → ℝ) (d : ℝ≥0)
    (hIntegrable : ∀ t : ℝ, Integrable (fun ω ↦ exp (t * X ω)) (κ ∘ₘ ν))
    (hMeas : ∀ᵐ s ∂ν, AEMeasurable X (κ s))
    (hBound : ∀ᵐ s ∂ν, ∀ᵐ ω ∂κ s, X ω ∈ Set.Icc (a s) (b s))
    (hMean : ∀ᵐ s ∂ν, ∫ ω, X ω ∂κ s = 0)
    (hWidth : ∀ᵐ s ∂ν, ‖b s - a s‖₊ ≤ d) :
    Kernel.HasSubgaussianMGF X ((d / 2) ^ 2) κ ν := by
  refine Kernel.HasSubgaussianMGF.of_rat hIntegrable ?_
  intro q
  filter_upwards [hMeas, hBound, hMean, hWidth] with s hXs hBounds hXsMean hWidth
  have hHoeffding : HasSubgaussianMGF X ((‖b s - a s‖₊ / 2) ^ 2) (κ s) :=
    ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero
      hXs hBounds hXsMean
  have hProxy : (‖b s - a s‖₊ / 2) ^ 2 ≤ (d / 2) ^ 2 := by
    gcongr
  calc
    mgf X (κ s) q
        ≤ exp (((‖b s - a s‖₊ / 2) ^ 2) * q ^ 2 / 2) :=
          hHoeffding.mgf_le q
    _ ≤ exp ((d / 2) ^ 2 * q ^ 2 / 2) := by
          gcongr

/-! ## Horvitz--Thompson residual identities -/

/-- The observed Horvitz--Thompson score for a unit with potential outcomes
y0, y1, propensity e, and binary treatment assignment. -/
noncomputable def htScore (e y0 y1 : ℝ) (treated : Bool) : ℝ :=
  if treated then y1 / e else -y0 / (1 - e)

/-- The unit-level treatment effect. -/
def unitEffect (y0 y1 : ℝ) : ℝ := y1 - y0

/-- The randomization residual after subtracting the unit's own effect. -/
noncomputable def htResidual (e y0 y1 : ℝ) (treated : Bool) : ℝ :=
  htScore e y0 y1 treated - unitEffect y0 y1

/-- Lower endpoint of the support interval for the HT residual. -/
noncomputable def htResidualLower (e y0 y1 : ℝ) : ℝ :=
  -y0 / (1 - e) - unitEffect y0 y1

/-- Upper endpoint of the support interval for the HT residual. -/
noncomputable def htResidualUpper (e y0 y1 : ℝ) : ℝ :=
  y1 / e - unitEffect y0 y1

/-- The Bernoulli assignment expectation of the HT residual is zero. -/
theorem ht_residual_bernoulli_centered
    (e y0 y1 : ℝ) (he0 : e ≠ 0) (he1 : e ≠ 1) :
    e * htResidual e y0 y1 true +
      (1 - e) * htResidual e y0 y1 false = 0 := by
  simp [htResidual, htScore, unitEffect]
  field_simp
  ring

/-- The residual support interval has width at most
1 / (eta * (1 - eta)) for bounded potential outcomes and overlap. -/
theorem ht_residual_width_le
    (eta e y0 y1 : ℝ)
    (hEta : 0 < eta) (hEtaHalf : eta ≤ 1 / 2)
    (hPropensity : eta ≤ e ∧ e ≤ 1 - eta)
    (hY0 : y0 ∈ Set.Icc 0 1) (hY1 : y1 ∈ Set.Icc 0 1) :
    htResidualUpper e y0 y1 - htResidualLower e y0 y1
      ≤ 1 / (eta * (1 - eta)) := by
  have he0 : 0 < e := lt_of_lt_of_le hEta hPropensity.1
  have he1 : 0 < 1 - e := by linarith [hPropensity.2]
  have hOneMinusEta : 0 < 1 - eta := by linarith [hEtaHalf]
  have hEtaProd : 0 < eta * (1 - eta) := by positivity
  have heProd : 0 < e * (1 - e) := by positivity
  have hProd : eta * (1 - eta) ≤ e * (1 - e) := by
    have hleft : 0 ≤ e - eta := sub_nonneg.mpr hPropensity.1
    have hright : 0 ≤ 1 - eta - e := by linarith [hPropensity.2]
    nlinarith [mul_nonneg hleft hright]
  have hInv : 1 / (e * (1 - e)) ≤ 1 / (eta * (1 - eta)) := by
    rw [div_le_div_iff₀ heProd hEtaProd]
    nlinarith
  have hOutcomes :
      y1 / e + y0 / (1 - e) ≤ 1 / e + 1 / (1 - e) := by
    apply add_le_add
    · exact div_le_div_of_nonneg_right hY1.2 (le_of_lt he0)
    · exact div_le_div_of_nonneg_right hY0.2 (le_of_lt he1)
  have hWidth :
      1 / e + 1 / (1 - e) = 1 / (e * (1 - e)) := by
    field_simp
    ring
  unfold htResidualUpper htResidualLower unitEffect
  calc
    y1 / e - (y1 - y0) - (-y0 / (1 - e) - (y1 - y0))
        = y1 / e + y0 / (1 - e) := by ring
    _ ≤ 1 / e + 1 / (1 - e) := hOutcomes
    _ = 1 / (e * (1 - e)) := hWidth
    _ ≤ 1 / (eta * (1 - eta)) := hInv

/-- Each realized HT residual is in the interval used in the width result. -/
theorem ht_residual_mem_interval
    (eta e y0 y1 : ℝ)
    (hEta : 0 < eta) (hEtaHalf : eta ≤ 1 / 2)
    (hPropensity : eta ≤ e ∧ e ≤ 1 - eta)
    (hY0 : y0 ∈ Set.Icc 0 1) (hY1 : y1 ∈ Set.Icc 0 1)
    (treated : Bool) :
    htResidual e y0 y1 treated ∈
      Set.Icc (htResidualLower e y0 y1) (htResidualUpper e y0 y1) := by
  have hWidth := ht_residual_width_le eta e y0 y1 hEta hEtaHalf hPropensity hY0 hY1
  have he0 : 0 ≤ e := le_trans (le_of_lt hEta) hPropensity.1
  have he1 : 0 ≤ 1 - e := by linarith [hPropensity.2]
  have hLeft : -y0 / (1 - e) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hY0.1) he1
  have hRight : 0 ≤ y1 / e := div_nonneg hY1.1 he0
  have hOrder : -y0 / (1 - e) ≤ y1 / e := le_trans hLeft hRight
  cases treated <;>
    simp [htResidual, htScore, unitEffect, htResidualLower, htResidualUpper,
      hOrder]

/-- Under the actual Bernoulli assignment law, the HT residual has
conditional mean zero. The measure assigns probability e to treatment
and 1-e to control. -/
theorem ht_residual_bernoulli_mean_zero
    (eta e y0 y1 : ℝ)
    (hEta : 0 < eta)
    (hPropensity : eta ≤ e ∧ e ≤ 1 - eta)
    (p : I) (hp : (p : ℝ) = e) :
    ∫ treated, htResidual e y0 y1 treated
      ∂ProbabilityTheory.bernoulliMeasure true false p = 0 := by
  have he0 : e ≠ 0 := ne_of_gt (lt_of_lt_of_le hEta hPropensity.1)
  have he1 : e ≠ 1 := by
    intro h
    have : e < 1 := by linarith [hPropensity.2, hEta]
    linarith
  rw [ProbabilityTheory.integral_bernoulliMeasure]
  rw [hp]
  simp only [smul_eq_mul]
  exact ht_residual_bernoulli_centered e y0 y1 he0 he1

/-- Hoeffding's lemma applied to the actual Bernoulli assignment measure.
The resulting proxy is bounded by (cEta / 2)^2, where
cEta = 1 / (eta * (1-eta)). This is a fixed-context theorem; the context
may vary across units and is handled by the conditional-kernel interface
below. -/
theorem ht_residual_bernoulli_subgaussian
    (eta e y0 y1 : ℝ)
    (hEta : 0 < eta) (hEtaHalf : eta ≤ 1 / 2)
    (hPropensity : eta ≤ e ∧ e ≤ 1 - eta)
    (hY0 : y0 ∈ Set.Icc 0 1) (hY1 : y1 ∈ Set.Icc 0 1)
    (p : I) (hp : (p : ℝ) = e) :
    HasSubgaussianMGF (htResidual e y0 y1)
      ((Real.toNNReal (1 / (eta * (1 - eta))) / 2) ^ 2)
      (ProbabilityTheory.bernoulliMeasure true false p) := by
  let lower := htResidualLower e y0 y1
  let upper := htResidualUpper e y0 y1
  have hIn : htResidual e y0 y1 false ∈ Set.Icc lower upper := by
    simpa [lower, upper] using
      ht_residual_mem_interval eta e y0 y1 hEta hEtaHalf hPropensity hY0 hY1 false
  have hOrder : lower ≤ upper := hIn.1.trans hIn.2
  have hWidthReal : upper - lower ≤ 1 / (eta * (1 - eta)) := by
    simpa [lower, upper] using
      ht_residual_width_le eta e y0 y1 hEta hEtaHalf hPropensity hY0 hY1
  have hWidthNN :
      ‖upper - lower‖₊ ≤ (1 / (eta * (1 - eta))).toNNReal := by
    rw [← Real.toNNReal_eq_nnNorm_of_nonneg (sub_nonneg.mpr hOrder)]
    exact Real.toNNReal_mono hWidthReal
  have hMeas : AEMeasurable (htResidual e y0 y1)
      (ProbabilityTheory.bernoulliMeasure true false p) := by
    fun_prop
  have hBound : ∀ᵐ treated ∂(ProbabilityTheory.bernoulliMeasure true false p),
      htResidual e y0 y1 treated ∈ Set.Icc lower upper := by
    filter_upwards [] with treated
    simpa [lower, upper] using
      ht_residual_mem_interval eta e y0 y1 hEta hEtaHalf hPropensity hY0 hY1 treated
  have hMean :
      ∫ treated, htResidual e y0 y1 treated
        ∂ProbabilityTheory.bernoulliMeasure true false p = 0 :=
    ht_residual_bernoulli_mean_zero eta e y0 y1 hEta hPropensity p hp
  have hHoeffding :
      HasSubgaussianMGF (htResidual e y0 y1)
        ((‖upper - lower‖₊ / 2) ^ 2)
        (ProbabilityTheory.bernoulliMeasure true false p) :=
    ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc_of_integral_eq_zero
      hMeas hBound hMean
  have hProxy :
      (‖upper - lower‖₊ / 2) ^ 2
        ≤ (Real.toNNReal (1 / (eta * (1 - eta))) / 2) ^ 2 := by
    gcongr
  refine ⟨hHoeffding.integrable_exp_mul, ?_⟩
  intro t
  calc
    mgf (htResidual e y0 y1)
        (ProbabilityTheory.bernoulliMeasure true false p) t
      ≤ exp (((‖upper - lower‖₊ / 2) ^ 2) * t ^ 2 / 2) :=
        hHoeffding.mgf_le t
    _ ≤ exp (((Real.toNNReal (1 / (eta * (1 - eta))) / 2) ^ 2) * t ^ 2 / 2) := by
      gcongr

/-- A fresh unit's centered treatment effect is sub-Gaussian with proxy one:
the unit effect lies in [-1,1], an interval of width two. -/
theorem unit_effect_centered_subgaussian
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (tau : Ω → ℝ) (tauPop : ℝ)
    (hMeas : AEMeasurable (fun ω ↦ tau ω - tauPop) μ)
    (hRange : ∀ᵐ ω ∂μ, tau ω ∈ Set.Icc (-1) 1)
    (hMean : ∫ ω, (tau ω - tauPop) ∂μ = 0) :
    HasSubgaussianMGF (fun ω ↦ tau ω - tauPop) 1 μ := by
  have hBound : ∀ᵐ ω ∂μ,
      tau ω - tauPop ∈ Set.Icc (-1 - tauPop) (1 - tauPop) := by
    filter_upwards [hRange] with ω hω
    exact ⟨by linarith [hω.1], by linarith [hω.2]⟩
  have h :=
    bounded_centered_subgaussian μ (fun ω ↦ tau ω - tauPop)
      (-1 - tauPop) (1 - tauPop) hMeas hBound hMean
  convert h using 1; norm_num [Real.norm_eq_abs]

/-- The two parts of the superpopulation score combine by conditional
expectation, not by assuming independence. The unit-effect term is
measurable with respect to the sigma-algebra containing the unit context;
the assignment residual is conditionally sub-Gaussian given that context. -/
theorem superpopulation_increment_subgaussian
    {Ω : Type*} {m mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    [StandardBorelSpace Ω] [IsFiniteMeasure μ]
    (hm : m ≤ mΩ)
    (unitFluctuation residual : Ω → ℝ)
    (cEta : ℝ≥0)
    (hUnit : HasSubgaussianMGF unitFluctuation 1 μ)
    (hUnitMeas : @Measurable Ω ℝ m _ unitFluctuation)
    (hResidual : HasCondSubgaussianMGF m hm residual ((cEta / 2) ^ 2) μ) :
    HasSubgaussianMGF (unitFluctuation + residual)
      (1 + (cEta / 2) ^ 2) μ := by
  exact HasSubgaussianMGF.add_of_hasCondSubgaussianMGF hm
    (hUnit.trim hm hUnitMeas) hResidual

/-- A unit effect in [-1,1], centered at the superpopulation ATE, lies
in an interval of width two. -/
theorem unit_effect_fluctuation_mem_interval
    (tau tauPop : ℝ) (hTau : tau ∈ Set.Icc (-1) 1) :
    tau - tauPop ∈ Set.Icc (-1 - tauPop) (1 - tauPop) := by
  exact ⟨by linarith [hTau.1], by linarith [hTau.2]⟩

/-- Hoeffding's lemma gives proxy one for a centered unit-effect fluctuation
supported on an interval of width two. -/
theorem unit_effect_proxy_is_one :
    ((2 : ℝ≥0) / 2) ^ 2 = 1 := by norm_num

/-! ## Corrected decomposition: conditional mgfs add without independence -/

/-- Retain the exact sampled unit while drawing only an assignment from
its context-dependent assignment kernel. The first output coordinate is
generated by the identity kernel, not by a second unit sampler. -/
noncomputable def sameUnitAssignmentKernel
    {A Ω : Type*} [MeasurableSpace A] [MeasurableSpace Ω]
    (assignmentKernel : Kernel A Ω) : Kernel A (A × Ω) :=
  Kernel.prod Kernel.id assignmentKernel

instance sameUnitAssignmentKernel_isMarkovKernel
    {A Ω : Type*} [MeasurableSpace A] [MeasurableSpace Ω]
    (assignmentKernel : Kernel A Ω) [IsMarkovKernel assignmentKernel] :
    IsMarkovKernel (sameUnitAssignmentKernel assignmentKernel) := by
  rw [sameUnitAssignmentKernel]
  infer_instance

/-- The retained unit coordinate equals the assignment-kernel input almost
surely. This is the same-unit invariant used by the causal bridge. -/
theorem sameUnitAssignmentKernel_fst_eq
    {A Ω : Type*} [MeasurableSpace A] [MeasurableSpace Ω]
    [MeasurableSingletonClass A]
    (assignmentKernel : Kernel A Ω) [IsMarkovKernel assignmentKernel]
    (a : A) :
    ∀ᵐ p ∂sameUnitAssignmentKernel assignmentKernel a, p.1 = a := by
  rw [sameUnitAssignmentKernel, Kernel.prod_apply]
  have hMeas : MeasurableSet {p : A × Ω | p.1 = a} := by
    exact (measurableSet_singleton a).preimage (by fun_prop)
  rw [Measure.ae_prod_iff_ae_ae hMeas]
  simp [Kernel.id_apply]

/-- If the unit-effect fluctuation is sub-Gaussian under the unit kernel and
the assignment residual is conditionally sub-Gaussian under the assignment
kernel evaluated at the retained sampled unit, their sum has the sum of the
proxies. No second unit is sampled, and no independence premise between
the two centered components is used. -/
theorem ht_increment_kernel_subgaussian
    {S A Ω : Type*} [MeasurableSpace S] [MeasurableSpace A]
    [MeasurableSpace Ω]
    (unitKernel : Kernel S A) [IsMarkovKernel unitKernel]
    (assignmentKernel : Kernel A Ω) [IsMarkovKernel assignmentKernel]
    (ν : Measure S) [SFinite ν]
    (unitFluctuation : A → ℝ) (randomizationResidual : A × Ω → ℝ)
    (unitProxy residualProxy : ℝ≥0)
    (hUnit : Kernel.HasSubgaussianMGF unitFluctuation unitProxy unitKernel ν)
    (hResidual : Kernel.HasSubgaussianMGF randomizationResidual residualProxy
      (sameUnitAssignmentKernel assignmentKernel) (unitKernel ∘ₘ ν)) :
    Kernel.HasSubgaussianMGF
      (fun p : A × (A × Ω) ↦ unitFluctuation p.1 + randomizationResidual p.2)
      (unitProxy + residualProxy)
      (unitKernel ⊗ₖ Kernel.prodMkLeft S
        (sameUnitAssignmentKernel assignmentKernel)) ν :=
  hUnit.add_comp hResidual

/-- The corrected variance proxy is 1 + (cEta/2)^2, equal to
(cEta^2+4)/4. Here cEta is the residual interval-width bound. -/
theorem corrected_proxy_identity (cEta : ℝ≥0) :
    1 + (cEta / 2) ^ 2 = (cEta ^ 2 + 4) / 4 := by
  ring

/-! ## Finite-look Azuma--Hoeffding concentration -/

/-- Two-sided Azuma--Hoeffding bound for a finite partial sum of strongly
adapted increments with a common conditional sub-Gaussian proxy. -/
theorem sum_abs_tail_bound
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    [StandardBorelSpace Ω] [IsZeroOrProbabilityMeasure μ]
    (ℱ : Filtration ℕ mΩ)
    (Y : ℕ → Ω → ℝ) (proxy : ℝ≥0)
    (hAdapted : StronglyAdapted ℱ Y)
    (hInitial : HasSubgaussianMGF (Y 0) proxy μ)
    (hConditional : ∀ i : ℕ,
      HasCondSubgaussianMGF (ℱ i) (ℱ.le i) (Y (i + 1)) proxy μ)
    (n : ℕ) (epsilon : ℝ) (hEpsilon : 0 ≤ epsilon) :
    μ.real {ω | epsilon ≤ |∑ i ∈ Finset.range n, Y i ω|}
      ≤ 2 * exp (-epsilon ^ 2 / (2 * (∑ _i ∈ Finset.range n, (proxy : ℝ)))) := by
  let Z : Ω → ℝ := fun ω ↦ ∑ i ∈ Finset.range n, Y i ω
  have hSum : HasSubgaussianMGF Z (∑ _i ∈ Finset.range n, proxy) μ :=
    ProbabilityTheory.HasSubgaussianMGF.sum_of_hasCondSubgaussianMGF
      hAdapted hInitial n (fun i _hi ↦ hConditional i)
  have hUpper :
      μ.real {ω | epsilon ≤ Z ω}
        ≤ exp (-epsilon ^ 2 / (2 * (∑ _i ∈ Finset.range n, (proxy : ℝ)))) := by
    simpa [Z, Finset.sum_const_zero, Finset.sum_const, nsmul_eq_mul] using
      hSum.measure_ge_le hEpsilon
  have hLower :
      μ.real {ω | epsilon ≤ -Z ω}
        ≤ exp (-epsilon ^ 2 / (2 * (∑ _i ∈ Finset.range n, (proxy : ℝ)))) := by
    simpa [Z, Finset.sum_const_zero, Finset.sum_const, nsmul_eq_mul] using
      hSum.neg.measure_ge_le hEpsilon
  have hSubset :
      {ω | epsilon ≤ |Z ω|}
        ⊆ {ω | epsilon ≤ Z ω} ∪ {ω | epsilon ≤ -Z ω} := by
    intro ω hω
    by_cases hZ : 0 ≤ Z ω
    · left
      simpa [abs_of_nonneg hZ] using hω
    · right
      have hZnonpos : Z ω ≤ 0 := le_of_lt (lt_of_not_ge hZ)
      have hAbs : |Z ω| = -Z ω := abs_of_nonpos hZnonpos
      simpa [hAbs] using hω
  calc
    μ.real {ω | epsilon ≤ |Z ω|}
        ≤ μ.real ({ω | epsilon ≤ Z ω} ∪ {ω | epsilon ≤ -Z ω}) :=
          measureReal_mono hSubset
    _ ≤ μ.real {ω | epsilon ≤ Z ω} + μ.real {ω | epsilon ≤ -Z ω} :=
          measureReal_union_le _ _
    _ ≤ exp (-epsilon ^ 2 / (2 * (∑ _i ∈ Finset.range n, (proxy : ℝ)))) +
        exp (-epsilon ^ 2 / (2 * (∑ _i ∈ Finset.range n, (proxy : ℝ)))) :=
          add_le_add hUpper hLower
    _ = 2 * exp (-epsilon ^ 2 / (2 * (∑ _i ∈ Finset.range n, (proxy : ℝ)))) := by ring

/-- The empirical mean of the first look centered increments. -/
noncomputable def meanError (Y : ℕ → Ω → ℝ) (look : ℕ) (ω : Ω) : ℝ :=
  (∑ i ∈ Finset.range look, Y i ω) / (look : ℝ)

/-- The exact one-look radius obtained by inverting the two-sided
sub-Gaussian tail bound for look increments and error allocation delta. -/
noncomputable def subgaussianMeanRadius
    (proxy delta : ℝ≥0) (look : ℕ) : ℝ :=
  Real.sqrt (2 * (proxy : ℝ) * Real.log (2 / (delta : ℝ)) / (look : ℝ))

/-- Finite-look concentration for the empirical mean. The result is derived
from the proved two-sided sum bound; the radius is not assumed as a premise. -/
theorem mean_error_tail_bound
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    [StandardBorelSpace Ω] [IsZeroOrProbabilityMeasure μ]
    (ℱ : Filtration ℕ mΩ)
    (Y : ℕ → Ω → ℝ) (proxy : ℝ≥0)
    (hAdapted : StronglyAdapted ℱ Y)
    (hInitial : HasSubgaussianMGF (Y 0) proxy μ)
    (hConditional : ∀ i : ℕ,
      HasCondSubgaussianMGF (ℱ i) (ℱ.le i) (Y (i + 1)) proxy μ)
    (look : ℕ) (hLook : 0 < look)
    (delta : ℝ≥0) (hDelta : 0 < delta) (hDeltaLt : delta < 2)
    (hProxy : 0 < proxy) :
    μ.real {ω | subgaussianMeanRadius proxy delta look
      ≤ |meanError Y look ω|} ≤ (delta : ℝ) := by
  have hLookReal : 0 < (look : ℝ) := by exact_mod_cast hLook
  have hDeltaReal : 0 < (delta : ℝ) := by exact_mod_cast hDelta
  have hDeltaLtReal : (delta : ℝ) < 2 := by exact_mod_cast hDeltaLt
  have hProxyReal : 0 < (proxy : ℝ) := by exact_mod_cast hProxy
  have hRatio : 1 < 2 / (delta : ℝ) := by
    rw [lt_div_iff₀ hDeltaReal]
    norm_num
    exact hDeltaLtReal
  have hLog : 0 < Real.log (2 / (delta : ℝ)) := Real.log_pos hRatio
  have hRadicand :
      0 < 2 * (proxy : ℝ) * Real.log (2 / (delta : ℝ)) / (look : ℝ) := by
    positivity
  let r := subgaussianMeanRadius proxy delta look
  have hrNonneg : 0 ≤ r := by
    dsimp [r, subgaussianMeanRadius]
    exact Real.sqrt_nonneg _
  have hrSq :
      r ^ 2 =
        2 * (proxy : ℝ) * Real.log (2 / (delta : ℝ)) / (look : ℝ) := by
    dsimp [r, subgaussianMeanRadius]
    exact Real.sq_sqrt (le_of_lt hRadicand)
  let epsilon := (look : ℝ) * r
  have hEpsilon : 0 ≤ epsilon :=
    mul_nonneg (le_of_lt hLookReal) hrNonneg
  have hSubset :
      {ω | r ≤ |meanError Y look ω|}
        ⊆ {ω | epsilon ≤ |∑ i ∈ Finset.range look, Y i ω|} := by
    intro ω hω
    have hMean : r ≤
        |(∑ i ∈ Finset.range look, Y i ω) / (look : ℝ)| := by
      simpa [meanError] using hω
    have hMean' : r ≤
        |∑ i ∈ Finset.range look, Y i ω| / (look : ℝ) := by
      simpa [abs_div, abs_of_pos hLookReal] using hMean
    have hScaled :
        r * (look : ℝ) ≤ |∑ i ∈ Finset.range look, Y i ω| :=
      (le_div_iff₀ hLookReal).mp hMean'
    simpa [epsilon, mul_comm] using hScaled
  have hTail := sum_abs_tail_bound ℱ Y proxy hAdapted hInitial
    hConditional look epsilon hEpsilon
  have hProxySum :
      (∑ _i ∈ Finset.range look, (proxy : ℝ)) =
        (look : ℝ) * (proxy : ℝ) := by
    simp [Finset.sum_const, nsmul_eq_mul]
  have hExponent :
      -(epsilon ^ 2) /
          (2 * (∑ _i ∈ Finset.range look, (proxy : ℝ))) =
        -Real.log (2 / (delta : ℝ)) := by
    rw [hProxySum]
    dsimp [epsilon]
    rw [mul_pow, hrSq]
    field_simp [ne_of_gt hLookReal, ne_of_gt hProxyReal]
  have hExp :
      2 * Real.exp (-Real.log (2 / (delta : ℝ))) = (delta : ℝ) := by
    rw [Real.exp_neg, Real.exp_log (by positivity : 0 < 2 / (delta : ℝ))]
    field_simp
  calc
    μ.real {ω | r ≤ |meanError Y look ω|}
        ≤ μ.real {ω | epsilon ≤ |∑ i ∈ Finset.range look, Y i ω|} :=
          measureReal_mono hSubset
    _ ≤ 2 * Real.exp
        (-(epsilon ^ 2) /
          (2 * (∑ _i ∈ Finset.range look, (proxy : ℝ)))) := hTail
    _ = (delta : ℝ) := by rw [hExponent]; exact hExp

/-! ## Countable error spending -/

/-- Countable union bound with a summable nonnegative error allocation.
The budget is expressed in NNReal, so its coercion to a real probability
bound is exact. -/
theorem anytime_union_bound
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (bad : ℕ → Set Ω) (allocation : ℕ → ℝ≥0) (budget : ℝ≥0)
    (hAllocationSummable : Summable allocation)
    (hAllocationTotal : (∑' n, allocation n) ≤ budget)
    (hMarginal : ∀ n, μ.real (bad n) ≤ (allocation n : ℝ)) :
    μ.real (⋃ n, bad n) ≤ (budget : ℝ) := by
  have hUnion : μ (⋃ n, bad n) ≤ ∑' n, μ (bad n) :=
    measure_iUnion_le bad
  have hEach : ∀ n, μ (bad n) ≤ (allocation n : ℝ≥0∞) := by
    intro n
    have hReal := hMarginal n
    rw [measureReal_def] at hReal
    calc
      μ (bad n) = ENNReal.ofReal ((μ (bad n)).toReal) := by
        rw [ENNReal.ofReal_toReal (measure_ne_top μ (bad n))]
      _ ≤ ENNReal.ofReal (allocation n : ℝ) :=
        ENNReal.ofReal_le_ofReal hReal
      _ = (allocation n : ℝ≥0∞) := by simp
  have hTsum :
      (∑' n, μ (bad n)) ≤ ∑' n, (allocation n : ℝ≥0∞) :=
    tsum_le_tsum hEach
  have hTsumCoercion :
      (∑' n, (allocation n : ℝ≥0∞)) =
        ((∑' n, allocation n : ℝ≥0) : ℝ≥0∞) :=
    ENNReal.tsum_coe_eq hAllocationSummable.hasSum
  have hBound :
      μ (⋃ n, bad n) ≤ (budget : ℝ≥0∞) := by
    calc
      μ (⋃ n, bad n) ≤ ∑' n, μ (bad n) := hUnion
      _ ≤ ∑' n, (allocation n : ℝ≥0∞) := hTsum
      _ = ((∑' n, allocation n : ℝ≥0) : ℝ≥0∞) := hTsumCoercion
      _ ≤ (budget : ℝ≥0∞) := by exact_mod_cast hAllocationTotal
  have hToReal := ENNReal.toReal_mono (by simp) hBound
  simpa [measureReal_def] using hToReal

/-- Anytime confidence-sequence coverage from marginal failure bounds.
Each bad event is a look at which the absolute estimation error exceeds
its declared radius. The allocation may be any pre-registered summable
sequence. -/
theorem anytime_confidence_sequence
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (estimateError : ℕ → Ω → ℝ) (radius : ℕ → ℝ)
    (allocation : ℕ → ℝ≥0) (budget : ℝ≥0)
    (hAllocationSummable : Summable allocation)
    (hAllocationTotal : (∑' n, allocation n) ≤ budget)
    (hMarginal : ∀ n, μ.real {ω | radius n ≤ |estimateError n ω|}
      ≤ (allocation n : ℝ)) :
    μ.real (⋃ n, {ω | radius n ≤ |estimateError n ω|}) ≤ (budget : ℝ) :=
  anytime_union_bound μ (fun n ↦ {ω | radius n ≤ |estimateError n ω|})
    allocation budget hAllocationSummable hAllocationTotal hMarginal

/-- Anytime-valid confidence sequence for the empirical mean of a
strongly adapted sub-Gaussian increment process. It combines the derived
per-look radius from mean_error_tail_bound with countable error spending.
The proxy supplied by superpopulation_increment_subgaussian is
1 + (cEta / 2)^2, which equals (cEta^2 + 4) / 4. -/
theorem anytime_mean_confidence_sequence
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) [IsProbabilityMeasure μ] [StandardBorelSpace Ω]
    (ℱ : Filtration ℕ mΩ)
    (Y : ℕ → Ω → ℝ) (proxy : ℝ≥0)
    (hAdapted : StronglyAdapted ℱ Y)
    (hInitial : HasSubgaussianMGF (Y 0) proxy μ)
    (hConditional : ∀ i : ℕ,
      HasCondSubgaussianMGF (ℱ i) (ℱ.le i) (Y (i + 1)) proxy μ)
    (hProxy : 0 < proxy)
    (allocation : ℕ → ℝ≥0) (budget : ℝ≥0)
    (hAllocationSummable : Summable allocation)
    (hAllocationTotal : (∑' n, allocation n) ≤ budget)
    (hAllocationPositive : ∀ n, 0 < allocation n)
    (hAllocationLtTwo : ∀ n, allocation n < 2) :
    μ.real (⋃ n, {ω | subgaussianMeanRadius proxy (allocation n) (n + 1)
      ≤ |meanError Y (n + 1) ω|}) ≤ (budget : ℝ) := by
  apply anytime_union_bound μ
    (fun n ↦ {ω | subgaussianMeanRadius proxy (allocation n) (n + 1)
      ≤ |meanError Y (n + 1) ω|})
    allocation budget hAllocationSummable hAllocationTotal
  intro n
  exact mean_error_tail_bound ℱ Y proxy hAdapted hInitial hConditional
    (n + 1) (Nat.zero_lt_succ n) (allocation n)
    (hAllocationPositive n) (hAllocationLtTwo n) hProxy


/-! ## The paper's explicit alpha-spending schedule -/

/-- Reciprocal consecutive-product weights. At look n + 1 this is
1 / ((n + 1) * (n + 2)), the index-shifted form of 1 / (n * (n + 1))
used in the paper. -/
noncomputable def inverseConsecutiveWeight (n : ℕ) : ℝ≥0 :=
  Real.toNNReal (1 / (((n : ℝ) + 1) * (((n : ℝ) + 1) + 1)))

/-- The exact Phase 04 alpha-spending allocation. -/
noncomputable def phase04AlphaAllocation (alpha : ℝ≥0) (n : ℕ) : ℝ≥0 :=
  alpha * inverseConsecutiveWeight n

/-- The reciprocal consecutive-product series sums to one. The proof is
the telescoping identity
1/((n+1)(n+2)) = 1/(n+1) - 1/(n+2). -/
theorem inverse_consecutive_weight_hasSum :
    HasSum inverseConsecutiveWeight 1 := by
  have hPartial (n : ℕ) :
      (∑ i ∈ Finset.range n,
        (1 : ℝ) / (((i : ℝ) + 1) * (((i : ℝ) + 1) + 1))) =
        1 - (1 / ((n : ℝ) + 1)) := by
    calc
      (∑ i ∈ Finset.range n,
          (1 : ℝ) / (((i : ℝ) + 1) * (((i : ℝ) + 1) + 1)))
          =
          ∑ i ∈ Finset.range n,
            ((1 / ((i : ℝ) + 1)) - (1 / (((i : ℝ) + 1) + 1))) := by
              apply Finset.sum_congr rfl
              intro i hi
              have h1 : (i : ℝ) + 1 ≠ 0 := by positivity
              have h2 : ((i : ℝ) + 1) + 1 ≠ 0 := by positivity
              field_simp; ring
      _ = (1 / ((0 : ℝ) + 1)) - (1 / ((n : ℝ) + 1)) := by
        rw [Finset.sum_sub_distrib]
        simpa using
          (Finset.sum_range_sub'
            (fun k : ℕ ↦ (1 : ℝ) / ((k : ℝ) + 1)) n)
      _ = 1 - (1 / ((n : ℝ) + 1)) := by norm_num
  have hLimit :
      Filter.Tendsto (fun n : ℕ ↦ 1 - (1 / ((n : ℝ) + 1)))
        Filter.atTop (𝓝 (1 : ℝ)) := by
    simpa using
      (tendsto_const_nhds.sub
        (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)))
  have hPartialLimit :
      Filter.Tendsto
        (fun n : ℕ ↦
          ∑ i ∈ Finset.range n,
            (1 : ℝ) / (((i : ℝ) + 1) * (((i : ℝ) + 1) + 1)))
        Filter.atTop (𝓝 (1 : ℝ)) := by
    convert hLimit using 1
    funext n
    exact hPartial n
  have hReal :
      HasSum
        (fun n : ℕ ↦
          (1 : ℝ) / (((n : ℝ) + 1) * (((n : ℝ) + 1) + 1)))
        1 :=
    (hasSum_iff_tendsto_nat_of_nonneg
      (fun n ↦ by positivity) 1).2 hPartialLimit
  have hNN :=
    hReal.toNNReal (fun n ↦ by positivity)
  have hOne : Real.toNNReal (1 : ℝ) = (1 : ℝ≥0) := by
    rw [Real.toNNReal_of_nonneg (by norm_num : (0 : ℝ) ≤ 1)]
    rfl
  have hNN' :
      HasSum
        (fun n : ℕ ↦ Real.toNNReal
          (1 / (((n : ℝ) + 1) * (((n : ℝ) + 1) + 1))))
        (1 : ℝ≥0) := by
    convert hNN using 1
    exact hOne.symm
  change HasSum
    (fun n : ℕ ↦ Real.toNNReal
      (1 / (((n : ℝ) + 1) * (((n : ℝ) + 1) + 1))))
    (1 : ℝ≥0)
  exact hNN'

/-- Multiplying the telescoping weights by alpha allocates exactly alpha
over all positive integer looks. -/
theorem phase04_alpha_allocation_hasSum (alpha : ℝ≥0) :
    HasSum (phase04AlphaAllocation alpha) alpha := by
  have h := inverse_consecutive_weight_hasSum
  have hMul := h.mul_left alpha
  rw [mul_one] at hMul
  change HasSum (fun n ↦ alpha * inverseConsecutiveWeight n) alpha
  exact hMul

theorem inverse_consecutive_weight_pos (n : ℕ) :
    0 < inverseConsecutiveWeight n := by
  unfold inverseConsecutiveWeight
  positivity

theorem inverse_consecutive_weight_le_one (n : ℕ) :
    inverseConsecutiveWeight n ≤ 1 := by
  unfold inverseConsecutiveWeight
  have hDenPos : 0 < ((n : ℝ) + 1) * (((n : ℝ) + 1) + 1) := by positivity
  have hDen : 1 ≤ ((n : ℝ) + 1) * (((n : ℝ) + 1) + 1) := by
    have hn : 0 ≤ (n : ℝ) := by positivity
    nlinarith
  have hRaw :
      1 / (((n : ℝ) + 1) * (((n : ℝ) + 1) + 1)) ≤ 1 := by
    rw [div_le_one₀ hDenPos]
    exact hDen
  simpa using Real.toNNReal_mono hRaw

theorem phase04_alpha_allocation_pos
    (alpha : ℝ≥0) (hAlpha : 0 < alpha) (n : ℕ) :
    0 < phase04AlphaAllocation alpha n := by
  exact mul_pos hAlpha (inverse_consecutive_weight_pos n)

theorem phase04_alpha_allocation_lt_two
    (alpha : ℝ≥0) (hAlpha : alpha < 1) (n : ℕ) :
    phase04AlphaAllocation alpha n < 2 := by
  have hMul :
      alpha * inverseConsecutiveWeight n ≤ alpha * 1 :=
    mul_le_mul_of_nonneg_left (inverse_consecutive_weight_le_one n) alpha.2
  have hLe : phase04AlphaAllocation alpha n ≤ alpha := by
    simpa [phase04AlphaAllocation] using hMul
  exact lt_of_le_of_lt hLe (lt_trans hAlpha (by norm_num))

/-- The empirical-mean confidence sequence with the exact Phase 04
allocation alpha / ((n+1)(n+2)). Its total failure budget is alpha,
proved by the telescoping series above. -/
theorem phase04_anytime_mean_confidence_sequence
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) [IsProbabilityMeasure μ] [StandardBorelSpace Ω]
    (ℱ : Filtration ℕ mΩ)
    (Y : ℕ → Ω → ℝ) (proxy : ℝ≥0)
    (hAdapted : StronglyAdapted ℱ Y)
    (hInitial : HasSubgaussianMGF (Y 0) proxy μ)
    (hConditional : ∀ i : ℕ,
      HasCondSubgaussianMGF (ℱ i) (ℱ.le i) (Y (i + 1)) proxy μ)
    (hProxy : 0 < proxy)
    (alpha : ℝ≥0) (hAlpha : 0 < alpha) (hAlphaLt : alpha < 1) :
    μ.real (⋃ n, {ω |
      subgaussianMeanRadius proxy (phase04AlphaAllocation alpha n) (n + 1)
        ≤ |meanError Y (n + 1) ω|}) ≤ (alpha : ℝ) := by
  have hAlloc := phase04_alpha_allocation_hasSum alpha
  have hSummable : Summable (phase04AlphaAllocation alpha) := hAlloc.summable
  have hTotal :
      (∑' n, phase04AlphaAllocation alpha n) ≤ alpha :=
    hAlloc.tsum_eq.le
  exact anytime_mean_confidence_sequence μ ℱ Y proxy hAdapted hInitial
    hConditional hProxy (phase04AlphaAllocation alpha) alpha hSummable hTotal
    (phase04_alpha_allocation_pos alpha hAlpha)
    (phase04_alpha_allocation_lt_two alpha hAlphaLt)

end RAIA.Phase04.Superpopulation
