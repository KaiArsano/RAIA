import Mathlib

open MeasureTheory
open scoped BigOperators

namespace RAIA.Phase03Formal

/-- A probability distribution on a finite type, represented by real masses. -/
structure FiniteDistribution (α : Type*) [Fintype α] where
  mass : α → ℝ
  mass_nonneg : ∀ a, 0 ≤ mass a
  mass_sum_one : ∑ a, mass a = 1

/-- A finite POMDP with a transition kernel and a joint observation/outcome
likelihood conditional on the previous and next states. -/
structure FinitePOMDP (S A O Y : Type*)
    [Fintype S] [Fintype A] [Fintype O] [Fintype Y] where
  transition : S → A → S → ℝ
  transition_nonneg : ∀ s a s', 0 ≤ transition s a s'
  transition_sum_one : ∀ s a, ∑ s', transition s a s' = 1
  observationOutcome : S → S → A → O → Y → ℝ
  observationOutcome_nonneg : ∀ s s' a o y, 0 ≤ observationOutcome s s' a o y
  observationOutcome_sum_one : ∀ s s' a,
    ∑ o, ∑ y, observationOutcome s s' a o y = 1

/-- Unnormalised posterior mass after action a and the joint evidence (o,y). -/
def bayesNumerator {S A O Y : Type*}
    [Fintype S] [Fintype A] [Fintype O] [Fintype Y]
    (m : FinitePOMDP S A O Y) (b : FiniteDistribution S)
    (a : A) (o : O) (y : Y) (s' : S) : ℝ :=
  ∑ s, b.mass s * m.transition s a s' * m.observationOutcome s s' a o y

/-- Marginal likelihood of the observed action-conditioned pair (o,y). -/
def bayesEvidence {S A O Y : Type*}
    [Fintype S] [Fintype A] [Fintype O] [Fintype Y]
    (m : FinitePOMDP S A O Y) (b : FiniteDistribution S)
    (a : A) (o : O) (y : Y) : ℝ :=
  ∑ s', bayesNumerator m b a o y s'

/-- Bayesian filtering update, defined when the joint evidence has positive
predictive probability. -/
def bayesFilter {S A O Y : Type*}
    [Fintype S] [Fintype A] [Fintype O] [Fintype Y]
    (m : FinitePOMDP S A O Y) (b : FiniteDistribution S)
    (a : A) (o : O) (y : Y)
    (hevidence : 0 < bayesEvidence m b a o y) : FiniteDistribution S where
  mass s' := bayesNumerator m b a o y s' / bayesEvidence m b a o y
  mass_nonneg s' := by
    apply div_nonneg
    · unfold bayesNumerator
      apply Finset.sum_nonneg
      intro s hs
      exact mul_nonneg (b.mass_nonneg s)
        (mul_nonneg (m.transition_nonneg s a s')
          (m.observationOutcome_nonneg s s' a o y))
    · exact le_of_lt hevidence
  mass_sum_one := by
    rw [Finset.sum_div]
    unfold bayesEvidence
    exact div_self (ne_of_gt hevidence)

/-- The posterior update explicitly conditions on both the observation and
the separately-recorded outcome. -/
theorem bayesFilter_formula {S A O Y : Type*}
    [Fintype S] [Fintype A] [Fintype O] [Fintype Y]
    (m : FinitePOMDP S A O Y) (b : FiniteDistribution S)
    (a : A) (o : O) (y : Y)
    (hevidence : 0 < bayesEvidence m b a o y) (s' : S) :
    (bayesFilter m b a o y hevidence).mass s' =
      (∑ s, b.mass s * m.transition s a s' *
        m.observationOutcome s s' a o y) / bayesEvidence m b a o y := rfl

/-! Finite Shannon entropy and conditional information. -/

/-- Shannon entropy of a finite mass function, using Mathlib's continuous
extension of -x log x at zero. -/
noncomputable def entropyMass {α : Type*} [Fintype α] (p : α → ℝ) : ℝ :=
  ∑ a, Real.negMulLog (p a)

/-- Entropy of a finite random variable under a finite source distribution. -/
noncomputable def variableEntropy {Ω α : Type*}
    [Fintype Ω] [Fintype α] [DecidableEq α]
    (p : FiniteDistribution Ω) (X : Ω → α) : ℝ :=
  entropyMass (fun a => ∑ ω, if X ω = a then p.mass ω else 0)

/-- Conditional entropy H(X|Z) = H(X,Z)-H(Z). -/
noncomputable def conditionalEntropy {Ω X Z : Type*}
    [Fintype Ω] [Fintype X] [Fintype Z]
    [DecidableEq X] [DecidableEq Z]
    (p : FiniteDistribution Ω) (x : Ω → X) (z : Ω → Z) : ℝ :=
  variableEntropy p (fun ω => (x ω, z ω)) - variableEntropy p z

/-- Conditional mutual information in its finite entropy form. -/
noncomputable def conditionalMutualInformation {Ω X Y Z : Type*}
    [Fintype Ω] [Fintype X] [Fintype Y] [Fintype Z]
    [DecidableEq X] [DecidableEq Y] [DecidableEq Z]
    (p : FiniteDistribution Ω) (x : Ω → X) (y : Ω → Y) (z : Ω → Z) : ℝ :=
  variableEntropy p (fun ω => (x ω, z ω)) +
    variableEntropy p (fun ω => (y ω, z ω)) -
    variableEntropy p z -
    variableEntropy p (fun ω => (x ω, y ω, z ω))

/-- Information cost when the current exact cumulative lineage is shared by
the source and decoder. -/
noncomputable def sharedLineageInformationCost {Ω S L Y Z : Type*}
    [Fintype Ω] [Fintype S] [Fintype L] [Fintype Y] [Fintype Z]
    [DecidableEq S] [DecidableEq L] [DecidableEq Y] [DecidableEq Z]
    (p : FiniteDistribution Ω) (s : Ω → S) (l : Ω → L)
    (y : Ω → Y) (z : Ω → Z) : ℝ :=
  variableEntropy p (fun ω => (s ω, l ω, z ω)) +
    variableEntropy p (fun ω => (y ω, l ω, z ω)) -
    variableEntropy p z -
    variableEntropy p (fun ω => (s ω, y ω, l ω, z ω))

/-- Predictive conditional information after conditioning on prior decoder
state and the current cumulative lineage. -/
noncomputable def predictiveConditionalInformation {Ω S L Y Z : Type*}
    [Fintype Ω] [Fintype S] [Fintype L] [Fintype Y] [Fintype Z]
    [DecidableEq S] [DecidableEq L] [DecidableEq Y] [DecidableEq Z]
    (p : FiniteDistribution Ω) (s : Ω → S) (l : Ω → L)
    (y : Ω → Y) (z : Ω → Z) : ℝ :=
  variableEntropy p (fun ω => (s ω, l ω, z ω)) +
    variableEntropy p (fun ω => (y ω, l ω, z ω)) -
    variableEntropy p (fun ω => (l ω, z ω)) -
    variableEntropy p (fun ω => (s ω, y ω, l ω, z ω))

/-- Sequential information chain rule. The current lineage variable l is the
entire cumulative lineage state L^t, not merely the newest provenance atom. -/
theorem sequential_information_chain_rule {Ω S L Y Z : Type*}
    [Fintype Ω] [Fintype S] [Fintype L] [Fintype Y] [Fintype Z]
    [DecidableEq S] [DecidableEq L] [DecidableEq Y] [DecidableEq Z]
    (p : FiniteDistribution Ω) (s : Ω → S) (l : Ω → L)
    (y : Ω → Y) (z : Ω → Z) :
    sharedLineageInformationCost p s l y z =
      conditionalEntropy p l z + predictiveConditionalInformation p s l y z := by
  simp only [sharedLineageInformationCost, conditionalEntropy,
    predictiveConditionalInformation]
  ring

/-! Conditional rate-distortion with losslessly decoded lineage. A test channel
is represented by its joint law q(S,L,S-hat); the marginal constraint keeps
the source pair fixed, and the decoder message is (L,S-hat). -/

/-- Entropy of the source lineage coordinate. -/
noncomputable def sourceLineageEntropy {S L : Type*}
    [Fintype S] [Fintype L]
    (p : FiniteDistribution (S × L)) : ℝ :=
  entropyMass (fun l => ∑ s, p.mass (s, l))

/-- The source-pair marginal constraint for a test channel q(S,L,S-hat). -/
def hasSourceMarginal {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L))
    (q : FiniteDistribution (S × L × A)) : Prop :=
  ∀ s l, ∑ a, q.mass (s, l, a) = p.mass (s, l)

/-- Conditional mutual information of S and S-hat given exact lineage L. -/
noncomputable def testChannelConditionalMI {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (q : FiniteDistribution (S × L × A)) : ℝ :=
  entropyMass (fun (s, l) => ∑ a, q.mass (s, l, a)) +
    entropyMass (fun (l, a) => ∑ s, q.mass (s, l, a)) -
    entropyMass (fun l => ∑ s, ∑ a, q.mass (s, l, a)) -
    entropyMass q.mass

/-- Mutual-information rate of source (S,L) and decoder message (L,S-hat).
The duplicated exact lineage field is represented once in the joint law. -/
noncomputable def markedTestChannelRate {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L))
    (q : FiniteDistribution (S × L × A)) : ℝ :=
  entropyMass p.mass +
    entropyMass (fun (l, a) => ∑ s, q.mass (s, l, a)) -
    entropyMass q.mass

/-- Expected distortion of a finite test channel. -/
noncomputable def testChannelDistortion {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (q : FiniteDistribution (S × L × A)) (d : S → A → ℝ) : ℝ :=
  ∑ s, ∑ l, ∑ a, q.mass (s, l, a) * d s a

/-- Feasible finite test channels at distortion level D. -/
def feasibleTestChannel {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L)) (d : S → A → ℝ) (D : ℝ) :
    Set (FiniteDistribution (S × L × A)) :=
  {q | hasSourceMarginal p q ∧ testChannelDistortion q d ≤ D}

/-- For each feasible test channel, total marked information rate is lineage
entropy plus conditional predictive mutual information. -/
theorem conditional_rate_objective_decomposition {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L))
    (q : FiniteDistribution (S × L × A))
    (hq : hasSourceMarginal p q) :
    markedTestChannelRate p q =
      sourceLineageEntropy p + testChannelConditionalMI q := by
  have hSL :
      entropyMass (fun (s, l) => ∑ a, q.mass (s, l, a)) = entropyMass p.mass := by
    unfold entropyMass
    apply Finset.sum_congr rfl
    intro x hx
    exact congrArg Real.negMulLog (hq x.1 x.2)
  have hL :
      entropyMass (fun l => ∑ s, ∑ a, q.mass (s, l, a)) =
        sourceLineageEntropy p := by
    unfold entropyMass sourceLineageEntropy
    apply Finset.sum_congr rfl
    intro l hl
    congr 1
    apply Finset.sum_congr rfl
    intro s hs
    exact hq s l
  unfold markedTestChannelRate testChannelConditionalMI
  rw [hSL, hL]
  ring

/-- Conditional predictive rates achievable at distortion D. -/
def conditionalRateValues {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L)) (d : S → A → ℝ) (D : ℝ) : Set ℝ :=
  {r | ∃ q ∈ feasibleTestChannel p d D, testChannelConditionalMI q = r}

/-- Total marked rates achievable at distortion D. -/
def markedRateValues {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L)) (d : S → A → ℝ) (D : ℝ) : Set ℝ :=
  {r | ∃ q ∈ feasibleTestChannel p d D, markedTestChannelRate p q = r}

/-- Conditional predictive rate-distortion functional. -/
noncomputable def conditionalRateDistortion {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L)) (d : S → A → ℝ) (D : ℝ) : ℝ :=
  sInf (conditionalRateValues p d D)

/-- Exact-lineage marked rate-distortion functional. -/
noncomputable def markedRateDistortion {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L)) (d : S → A → ℝ) (D : ℝ) : ℝ :=
  sInf (markedRateValues p d D)

/-- Translation of an infimum by a real constant. -/
theorem sInf_image_add_const (s : Set ℝ) (c : ℝ)
    (hne : s.Nonempty) (hbdd : BddBelow s) :
    sInf ((fun x : ℝ => c + x) '' s) = c + sInf s := by
  have hne' : ((fun x : ℝ => c + x) '' s).Nonempty := by
    rcases hne with ⟨x, hx⟩
    exact ⟨c + x, ⟨x, hx, rfl⟩⟩
  have hbdd' : BddBelow ((fun x : ℝ => c + x) '' s) := by
    refine ⟨c + sInf s, ?_⟩
    rintro y ⟨x, hx, rfl⟩
    exact add_le_add_left (csInf_le hbdd hx) c
  apply le_antisymm
  · apply le_csInf hne'
    rintro y ⟨x, hx, rfl⟩
    exact add_le_add_left (csInf_le hbdd hx) c
  · have hlow : sInf ((fun x : ℝ => c + x) '' s) - c ≤ sInf s := by
      apply le_csInf hne
      intro x hx
      have hmem : c + x ∈ (fun x : ℝ => c + x) '' s := ⟨x, hx, rfl⟩
      have hle := csInf_le hbdd' hmem
      linarith
    linarith

/-- Conditional rate-distortion identity for finite alphabets. The nonempty
and bounded-below assumptions are exactly what is needed for the infima over
feasible finite test channels to be real-valued. -/
theorem conditional_rate_distortion_identity {S L A : Type*}
    [Fintype S] [Fintype L] [Fintype A]
    (p : FiniteDistribution (S × L)) (d : S → A → ℝ) (D : ℝ)
    (hne : (conditionalRateValues p d D).Nonempty)
    (hbdd : BddBelow (conditionalRateValues p d D)) :
    markedRateDistortion p d D =
      sourceLineageEntropy p + conditionalRateDistortion p d D := by
  have hsets :
      markedRateValues p d D =
        (fun r : ℝ => sourceLineageEntropy p + r) '' conditionalRateValues p d D := by
    ext r
    constructor
    · rintro ⟨q, hq, hr⟩
      refine ⟨testChannelConditionalMI q, ⟨q, hq, rfl⟩, ?_⟩
      rw [← conditional_rate_objective_decomposition p q hq.1]
      exact hr
    · rintro ⟨r', ⟨q, hq, hr'⟩, rfl⟩
      refine ⟨q, hq, ?_⟩
      rw [conditional_rate_objective_decomposition p q hq.1, hr']
  unfold markedRateDistortion conditionalRateDistortion
  rw [hsets, sInf_image_add_const _ _ hne hbdd]

/-! ## Approximate transformation composition -/

/-- Iterated total-variation errors add along a common sequence of outcome
laws. Mathlib's tvDist is the full variation convention (range up to 2 for
probability measures); the utility inequality uses its half-factor. -/
theorem tvDist_iterate_bound {α : Type*} [MeasurableSpace α]
    (μ : ℕ → Measure α) (ε : ℕ → ℝ)
    (hfinite : ∀ n, IsFiniteMeasure (μ n))
    (hstep : ∀ n, tvDist (μ (n + 1)) (μ n) ≤ ε n) :
    ∀ n, tvDist (μ n) (μ 0) ≤ ∑ k ∈ Finset.range n, ε k := by
  intro n
  induction n with
  | zero =>
      simp
  | succ n ih =>
      letI : IsFiniteMeasure (μ n) := hfinite n
      letI : IsFiniteMeasure (μ (n + 1)) := hfinite (n + 1)
      calc
        tvDist (μ (n + 1)) (μ 0)
            ≤ tvDist (μ (n + 1)) (μ n) + tvDist (μ n) (μ 0) :=
              MeasureTheory.tvDist_triangle _ _ _
        _ ≤ ε n + ∑ k ∈ Finset.range n, ε k :=
              add_le_add (hstep n) ih
        _ = ∑ k ∈ Finset.range (n + 1), ε k := by
              rw [Finset.sum_range_succ]
              ring

/-- Exact registered lineage preservation composes over finite sequences. -/
theorem lineage_iterate_eq {L : Type*}
    (lineage : ℕ → L)
    (hstep : ∀ n, lineage (n + 1) = lineage n) :
    ∀ n, lineage n = lineage 0 := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [hstep n, ih]

/-- Approximate predictive transformations accumulate TV error by addition,
while exact registered lineage remains unchanged. -/
theorem approximate_transformation_composition {α L : Type*}
    [MeasurableSpace α]
    (μ : ℕ → Measure α) (lineage : ℕ → L) (ε : ℕ → ℝ)
    (hfinite : ∀ n, IsFiniteMeasure (μ n))
    (hstep : ∀ n, tvDist (μ (n + 1)) (μ n) ≤ ε n)
    (hlineage : ∀ n, lineage (n + 1) = lineage n) :
    ∀ n, tvDist (μ n) (μ 0) ≤ ∑ k ∈ Finset.range n, ε k ∧
      lineage n = lineage 0 := by
  intro n
  exact ⟨tvDist_iterate_bound μ ε hfinite hstep n,
    lineage_iterate_eq lineage hlineage n⟩

end RAIA.Phase03Formal
