import Mathlib

open MeasureTheory
open scoped BigOperators

namespace RAIA.Phase03Formal

/-- Finite sums commute when their index types are finite. -/
private theorem fintype_sum_comm'
    {α β : Type*} [Fintype α] [Fintype β]
    (f : α → β → ℝ) :
    (∑ a : α, ∑ b : β, f a b) = ∑ b : β, ∑ a : α, f a b := by
  classical
  exact Finset.sum_comm
    (s := (Finset.univ : Finset α))
    (t := (Finset.univ : Finset β))
    (f := f)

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
noncomputable def bayesFilter {S A O Y : Type*}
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
      exact mul_nonneg
        (mul_nonneg (b.mass_nonneg s) (m.transition_nonneg s a s'))
        (m.observationOutcome_nonneg s s' a o y)
    · exact le_of_lt hevidence
  mass_sum_one := by
    rw [← Finset.sum_div]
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
 
/-- Predictive evidence is nonnegative for every observed pair. -/
theorem bayesEvidence_nonneg {S A O Y : Type*}
    [Fintype S] [Fintype A] [Fintype O] [Fintype Y]
    (m : FinitePOMDP S A O Y) (b : FiniteDistribution S)
    (a : A) (o : O) (y : Y) :
    0 ≤ bayesEvidence m b a o y := by
  unfold bayesEvidence bayesNumerator
  apply Finset.sum_nonneg
  intro s' hs'
  apply Finset.sum_nonneg
  intro s hs
  exact mul_nonneg
    (mul_nonneg (b.mass_nonneg s) (m.transition_nonneg s a s'))
    (m.observationOutcome_nonneg s s' a o y)

/-- The predictive evidence probabilities over all observation/outcome
pairs sum to one. This uses normalization of the prior and both POMDP
kernels, so the Bayesian numerator comes from a genuine joint law. -/
theorem bayesEvidence_total_one {S A O Y : Type*}
    [Fintype S] [Fintype A] [Fintype O] [Fintype Y]
    (m : FinitePOMDP S A O Y) (b : FiniteDistribution S) (a : A) :
    (∑ o, ∑ y, bayesEvidence m b a o y) = 1 := by
  classical
  unfold bayesEvidence bayesNumerator
  have hreorder :
      (∑ o, ∑ y, ∑ s', ∑ s,
        b.mass s * m.transition s a s' *
          m.observationOutcome s s' a o y) =
      ∑ s, ∑ s', ∑ o, ∑ y,
        b.mass s * m.transition s a s' *
          m.observationOutcome s s' a o y := by
    let f : S → S → O → Y → ℝ :=
      fun s s' o y =>
        b.mass s * m.transition s a s' *
          m.observationOutcome s s' a o y
    change (∑ o, ∑ y, ∑ s', ∑ s, f s s' o y) =
      ∑ s, ∑ s', ∑ o, ∑ y, f s s' o y
    calc
      (∑ o, ∑ y, ∑ s', ∑ s, f s s' o y)
          = ∑ o, ∑ y, ∑ s, ∑ s', f s s' o y := by
              apply Finset.sum_congr rfl
              intro o ho
              apply Finset.sum_congr rfl
              intro y hy
              exact fintype_sum_comm' (fun s' s => f s s' o y)
      _ = ∑ o, ∑ s, ∑ y, ∑ s', f s s' o y := by
              apply Finset.sum_congr rfl
              intro o ho
              exact fintype_sum_comm' (fun y s => ∑ s', f s s' o y)
      _ = ∑ s, ∑ o, ∑ y, ∑ s', f s s' o y :=
              fintype_sum_comm' (fun o s => ∑ y, ∑ s', f s s' o y)
      _ = ∑ s, ∑ o, ∑ s', ∑ y, f s s' o y := by
              apply Finset.sum_congr rfl
              intro s hs
              apply Finset.sum_congr rfl
              intro o ho
              exact fintype_sum_comm' (fun s' y => f s s' o y)
      _ = ∑ s, ∑ s', ∑ o, ∑ y, f s s' o y := by
              apply Finset.sum_congr rfl
              intro s hs
              exact fintype_sum_comm' (fun o s' => ∑ y, f s s' o y)

  calc
    _ = ∑ s, ∑ s', ∑ o, ∑ y,
          b.mass s * m.transition s a s' *
            m.observationOutcome s s' a o y := hreorder
    _ = ∑ s, ∑ s', b.mass s * m.transition s a s' := by
          apply Finset.sum_congr rfl
          intro s hs
          apply Finset.sum_congr rfl
          intro s' hs'
          calc
            (∑ o : O, ∑ y : Y,
                b.mass s * m.transition s a s' *
                  m.observationOutcome s s' a o y) =
              ∑ o : O, (b.mass s * m.transition s a s') *
                (∑ y : Y, m.observationOutcome s s' a o y) := by
                  apply Finset.sum_congr rfl
                  intro o ho
                  change
                    (∑ y ∈ Finset.univ,
                      (b.mass s * m.transition s a s') *
                        m.observationOutcome s s' a o y) =
                    (b.mass s * m.transition s a s') *
                      (∑ y ∈ Finset.univ,
                        m.observationOutcome s s' a o y)
                  exact (Finset.mul_sum Finset.univ
                    (fun y : Y => m.observationOutcome s s' a o y)
                    (b.mass s * m.transition s a s')).symm
            _ = (b.mass s * m.transition s a s') *
                (∑ o : O, ∑ y : Y,
                  m.observationOutcome s s' a o y) := by
                  change
                    (∑ o ∈ Finset.univ,
                      (b.mass s * m.transition s a s') *
                        (∑ y ∈ Finset.univ,
                          m.observationOutcome s s' a o y)) =
                    (b.mass s * m.transition s a s') *
                      (∑ o ∈ Finset.univ, ∑ y ∈ Finset.univ,
                        m.observationOutcome s s' a o y)
                  exact (Finset.mul_sum Finset.univ
                    (fun o : O => ∑ y : Y,
                      m.observationOutcome s s' a o y)
                    (b.mass s * m.transition s a s')).symm
            _ = b.mass s * m.transition s a s' := by
                  rw [m.observationOutcome_sum_one s s' a, mul_one]
    _ = ∑ s, b.mass s := by
          apply Finset.sum_congr rfl
          intro s hs
          rw [← Finset.mul_sum, m.transition_sum_one s a, mul_one]
    _ = 1 := b.mass_sum_one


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
    have hxinf := csInf_le hbdd hx
    linarith
  apply le_antisymm
  · have hlow : sInf ((fun x : ℝ => c + x) '' s) - c ≤ sInf s := by
      apply le_csInf hne
      intro x hx
      have hmem : c + x ∈ (fun x : ℝ => c + x) '' s := ⟨x, hx, rfl⟩
      have hle : sInf ((fun x : ℝ => c + x) '' s) ≤ c + x :=
        csInf_le hbdd' hmem
      linarith
    linarith
  · apply le_csInf hne'
    rintro y ⟨x, hx, rfl⟩
    have hxinf := csInf_le hbdd hx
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
      change sourceLineageEntropy p + testChannelConditionalMI q = r
      rw [← conditional_rate_objective_decomposition p q hq.1]
      exact hr
    · rintro ⟨r', ⟨q, hq, hr'⟩, rfl⟩
      refine ⟨q, hq, ?_⟩
      change markedTestChannelRate p q = sourceLineageEntropy p + r'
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

/-! ## Measure-theoretic bounded-utility total-variation inequality

Mathlib's `tvDist` uses the full variation convention, with maximum value
2 for probability measures.  The event-supremum convention used in the
mathematical foundations is `tvDist / 2`.  The theorem below is stated in
Mathlib's convention, so its right-hand side contains the factor 1/2.
-/

/-- For probability measures and a measurable bounded utility, the
difference of expectations is bounded by the half-total-variation distance
times the utility range.  This is the measure-theoretic statement on an
arbitrary measurable space, not merely a finite-alphabet check. -/
theorem bounded_utility_tvDist {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (f : α → ℝ) (hf : Measurable f) (m M : ℝ)
    (hlo : ∀ x, m ≤ f x) (hhi : ∀ x, f x ≤ M) :
    |(∫ x, f x ∂μ) - (∫ x, f x ∂ν)| ≤
      ((M - m) / 2) * MeasureTheory.tvDist μ ν := by
  let c : ℝ := (m + M) / 2
  let g : α → ℝ := fun x => f x - c
  let σ : SignedMeasure α := μ.toSignedMeasure - ν.toSignedMeasure
  have hgBound (x : α) : ‖g x‖ ≤ (M - m) / 2 := by
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> dsimp [g, c] <;> linarith [hlo x, hhi x]
  have hμf : Integrable f μ := by
    apply Integrable.of_bound hf.aestronglyMeasurable (max |m| |M|)
    filter_upwards [] with x
    rw [Real.norm_eq_abs]
    apply abs_le.mpr
    constructor
    · exact le_trans (neg_le_neg (le_max_left |m| |M|))
        (le_trans (neg_abs_le m) (hlo x))
    · exact le_trans (hhi x)
        (le_trans (le_abs_self M) (le_max_right |m| |M|))
  have hνf : Integrable f ν := by
    apply Integrable.of_bound hf.aestronglyMeasurable (max |m| |M|)
    filter_upwards [] with x
    rw [Real.norm_eq_abs]
    apply abs_le.mpr
    constructor
    · exact le_trans (neg_le_neg (le_max_left |m| |M|))
        (le_trans (neg_abs_le m) (hlo x))
    · exact le_trans (hhi x)
        (le_trans (le_abs_self M) (le_max_right |m| |M|))
  have hμg : Integrable g μ := by
    apply Integrable.of_bound (hf.sub measurable_const).aestronglyMeasurable
      ((M - m) / 2)
    filter_upwards [] with x
    exact hgBound x
  have hνg : Integrable g ν := by
    apply Integrable.of_bound (hf.sub measurable_const).aestronglyMeasurable
      ((M - m) / 2)
    filter_upwards [] with x
    exact hgBound x
  have hsum : Integrable g (μ + ν) :=
    integrable_add_measure.2 ⟨hμg, hνg⟩
  have hvar : σ.variation ≤ μ + ν := by
    dsimp [σ]
    calc
      (μ.toSignedMeasure - ν.toSignedMeasure).variation ≤
          μ.toSignedMeasure.variation + ν.toSignedMeasure.variation :=
        VectorMeasure.variation_sub_le
      _ = μ + ν := by simp
  have hσ : σ.Integrable g := hsum.mono_measure hvar
  have hμs : μ.toSignedMeasure.Integrable g := by
    simpa [VectorMeasure.Integrable, Measure.variation_toSignedMeasure] using hμg
  have hνs : ν.toSignedMeasure.Integrable g := by
    simpa [VectorMeasure.Integrable, Measure.variation_toSignedMeasure] using hνg
  have hSigned :
      ∫ᵛ x, g x ∂<•σ = (∫ x, g x ∂μ) - (∫ x, g x ∂ν) := by
    simpa [σ] using
      (VectorMeasure.integral_sub_vectorMeasure
        (μ := μ.toSignedMeasure) (ν := ν.toSignedMeasure)
        (B := (ContinuousLinearMap.lsmul ℝ ℝ).flip) hμs hνs)
  have hCenter :
      (∫ x, g x ∂μ) - (∫ x, g x ∂ν) =
        (∫ x, f x ∂μ) - (∫ x, f x ∂ν) := by
    dsimp [g]
    rw [integral_sub hμf (integrable_const c),
      integral_sub hνf (integrable_const c)]
    simp [c]
  have hvarFinite : IsFiniteMeasure σ.variation :=
    isFiniteMeasure_of_le (μ + ν) hvar
  letI : IsFiniteMeasure σ.variation := hvarFinite
  have hBoundIntegral :
      (∫ x, ‖g x‖ ∂σ.variation) ≤
        ((M - m) / 2) * σ.variation.real Set.univ := by
    calc
      (∫ x, ‖g x‖ ∂σ.variation) ≤
          ∫ x, ((M - m) / 2) ∂σ.variation :=
        integral_mono_ae hσ.norm (integrable_const _) (by
          filter_upwards [] with x
          exact hgBound x)
      _ = ((M - m) / 2) * σ.variation.real Set.univ := by
        simp [smul_eq_mul, mul_comm]
  have hvarTV : σ.variation.real Set.univ = MeasureTheory.tvDist μ ν := by
    change (σ.variation Set.univ).toReal = MeasureTheory.tvDist μ ν
    rw [tvDist, etvDist_eq_etvDist_toSignedMeasure]
    rfl
  calc
    |(∫ x, f x ∂μ) - (∫ x, f x ∂ν)| =
        ‖∫ᵛ x, g x ∂<•σ‖ := by
          rw [← hCenter, ← hSigned, Real.norm_eq_abs]
    _ ≤ ∫ x, ‖g x‖ ∂σ.variation := by
      simpa using
        (VectorMeasure.norm_integral_le_integral_norm
          (μ := σ) (B := (ContinuousLinearMap.lsmul ℝ ℝ).flip) (f := g))
    _ ≤ ((M - m) / 2) * σ.variation.real Set.univ := hBoundIntegral
    _ = ((M - m) / 2) * MeasureTheory.tvDist μ ν := by rw [hvarTV]

/-- The same utility inequality in the common event-supremum convention
TV(P,Q) = tvDist(P,Q)/2, whose range on probability measures is [0,1]. -/
noncomputable def eventTotalVariation {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) : ℝ :=
  MeasureTheory.tvDist μ ν / 2

theorem bounded_utility_eventTotalVariation {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (f : α → ℝ) (hf : Measurable f) (m M : ℝ)
    (hlo : ∀ x, m ≤ f x) (hhi : ∀ x, f x ≤ M) :
    |(∫ x, f x ∂μ) - (∫ x, f x ∂ν)| ≤
      (M - m) * eventTotalVariation μ ν := by
  simpa [eventTotalVariation, div_eq_mul_inv, mul_assoc, mul_comm, mul_left_comm] using
    (bounded_utility_tvDist μ ν f hf m M hlo hhi)

/-- Event-supremum total variation of probability measures is at most one. -/
theorem eventTotalVariation_le_one {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν] :
    eventTotalVariation μ ν ≤ 1 := by
  unfold eventTotalVariation
  have h := MeasureTheory.tvDist_le_add (μ := μ) (ν := ν)
  have hμ : μ.real Set.univ = 1 := by simp
  have hν : ν.real Set.univ = 1 := by simp
  rw [hμ, hν] at h
  linarith


/-- Capped composition in the paper's event-supremum normalization for
probability measures. Since event total variation is at most one, the
accumulated bound is capped at one. -/
theorem eventTV_iterate_bound {α : Type*} [MeasurableSpace α]
    (μ : ℕ → Measure α) (ε : ℕ → ℝ)
    (hprob : ∀ n, IsProbabilityMeasure (μ n))
    (hstep : ∀ n, eventTotalVariation (μ (n + 1)) (μ n) ≤ ε n) :
    ∀ n, eventTotalVariation (μ n) (μ 0) ≤
      min 1 (∑ k ∈ Finset.range n, ε k) := by
  intro n
  have hfinite : ∀ k, IsFiniteMeasure (μ k) := by
    intro k
    letI : IsProbabilityMeasure (μ k) := hprob k
    infer_instance
  have hfull : ∀ k, MeasureTheory.tvDist (μ (k + 1)) (μ k) ≤ 2 * ε k := by
    intro k
    have hk := hstep k
    unfold eventTotalVariation at hk
    linarith
  have hraw := tvDist_iterate_bound μ (fun k => 2 * ε k) hfinite hfull n
  have hsum :
      (∑ k ∈ Finset.range n, (2 * ε k)) =
        2 * (∑ k ∈ Finset.range n, ε k) := by
    rw [← Finset.mul_sum]
  have hhalf :
      MeasureTheory.tvDist (μ n) (μ 0) / 2 ≤
        (∑ k ∈ Finset.range n, (2 * ε k)) / 2 := by
    have h := hraw
    linarith
  have herror :
      eventTotalVariation (μ n) (μ 0) ≤
        ∑ k ∈ Finset.range n, ε k := by
    unfold eventTotalVariation
    rw [hsum] at hhalf
    simpa using hhalf
  have hcap : eventTotalVariation (μ n) (μ 0) ≤ 1 := by
    letI : IsProbabilityMeasure (μ n) := hprob n
    letI : IsProbabilityMeasure (μ 0) := hprob 0
    exact eventTotalVariation_le_one (μ n) (μ 0)
  exact le_min hcap herror

/-- The full approximate-transformation composition theorem in the
probability/event-TV convention: accumulated predictive error is capped at
one, and exact registered lineage is unchanged. -/
theorem approximate_transformation_composition_eventTV {α L : Type*}
    [MeasurableSpace α]
    (μ : ℕ → Measure α) (lineage : ℕ → L) (ε : ℕ → ℝ)
    (hprob : ∀ n, IsProbabilityMeasure (μ n))
    (hstep : ∀ n, eventTotalVariation (μ (n + 1)) (μ n) ≤ ε n)
    (hlineage : ∀ n, lineage (n + 1) = lineage n) :
    ∀ n, eventTotalVariation (μ n) (μ 0) ≤
      min 1 (∑ k ∈ Finset.range n, ε k) ∧ lineage n = lineage 0 := by
  intro n
  exact ⟨eventTV_iterate_bound μ ε hprob hstep n,
    lineage_iterate_eq lineage hlineage n⟩


/-- Query-family form of approximate transformation composition. Every query
in a fixed declared family receives the same accumulated TV-error bound,
while the registered lineage sidecar remains exactly unchanged. -/
theorem approximate_transformation_composition_all_queries
    {Q α L : Type*} [MeasurableSpace α]
    (μ : Q → ℕ → Measure α) (lineage : ℕ → L) (ε : ℕ → ℝ)
    (hprob : ∀ q n, IsProbabilityMeasure (μ q n))
    (hstep : ∀ q n,
      eventTotalVariation (μ q (n + 1)) (μ q n) ≤ ε n)
    (hlineage : ∀ n, lineage (n + 1) = lineage n) :
    ∀ q n,
      eventTotalVariation (μ q n) (μ q 0) ≤
        min 1 (∑ k ∈ Finset.range n, ε k) ∧ lineage n = lineage 0 := by
  intro q n
  exact ⟨eventTV_iterate_bound (fun t => μ q t) ε
      (fun t => hprob q t) (fun t => hstep q t) n,
    lineage_iterate_eq lineage hlineage n⟩


end RAIA.Phase03Formal
