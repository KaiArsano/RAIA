import Mathlib

namespace RAIA.Phase08

variable {α : Type*} [DecidableEq α]

abbrev State := Finset α × Finset α

/-- Revoke F and add only candidate IDs not already blocked. -/
def transition (F N : Finset α) (s : State) : State :=
  (s.1 \ F ∪ (N \ (s.2 ∪ F)), s.2 ∪ F)

def revoke (F : Finset α) (s : State) : State :=
  transition F ∅ s

def replacement (F N : Finset α) (s : State) : State :=
  transition F N s

def Consistent (s : State) : Prop :=
  ∀ x, x ∈ s.1 → x ∈ s.2 → False

theorem transition_comp (F₁ N₁ F₂ N₂ : Finset α) (s : State) :
    transition F₂ N₂ (transition F₁ N₁ s) =
      transition (F₁ ∪ F₂) (N₁ ∪ N₂) s := by
  rcases s with ⟨A, B⟩
  apply Prod.ext
  · ext x
    simp [transition, Finset.mem_union, Finset.mem_sdiff]
    tauto
  · ext x
    simp [transition, Finset.mem_union]
    tauto

theorem transition_commute (F₁ N₁ F₂ N₂ : Finset α) (s : State) :
    transition F₂ N₂ (transition F₁ N₁ s) =
      transition F₁ N₁ (transition F₂ N₂ s) := by
  calc
    transition F₂ N₂ (transition F₁ N₁ s) =
        transition (F₁ ∪ F₂) (N₁ ∪ N₂) s :=
      transition_comp F₁ N₁ F₂ N₂ s
    _ = transition (F₂ ∪ F₁) (N₂ ∪ N₁) s := by simp [Finset.union_comm]
    _ = transition F₁ N₁ (transition F₂ N₂ s) :=
      (transition_comp F₂ N₂ F₁ N₁ s).symm

theorem transition_idempotent (F N : Finset α) (s : State) :
    transition F N (transition F N s) = transition F N s := by
  rw [transition_comp F N F N s]
  simp [transition]

theorem revoke_idempotent (F : Finset α) (s : State) :
    revoke F (revoke F s) = revoke F s := by
  exact transition_idempotent F ∅ s

theorem blocked_monotone (F N : Finset α) (s : State) :
    ∀ x, x ∈ s.2 → x ∈ (transition F N s).2 := by
  intro x hx
  simp [transition, hx]

theorem transition_preserves_consistency (F N : Finset α) (s : State)
    (h : Consistent s) : Consistent (transition F N s) := by
  intro x hxActive hxBlocked
  simp [transition, Finset.mem_union, Finset.mem_sdiff] at hxActive hxBlocked
  rcases hxActive with hOld | hNew
  · rcases hxBlocked with hBlocked | hRevoked
    · exact h x hOld.1 hBlocked
    · exact hOld.2 hRevoked
  · rcases hxBlocked with hBlocked | hRevoked
    · exact hNew.2.1 hBlocked
    · exact hNew.2.2 hRevoked

/-- Aggregate a finite operation sequence into unioned revoke/add sets. -/
def aggregate : List (Finset α × Finset α) → State
  | [] => (∅, ∅)
  | op :: ops =>
      (op.1 ∪ (aggregate ops).1, op.2 ∪ (aggregate ops).2)

/-- Apply a sequence from left to right (the head is applied first). -/
def runSequence : List (Finset α × Finset α) → State → State
  | [], s => s
  | op :: ops, s => runSequence ops (transition op.1 op.2 s)

theorem runSequence_normal_form (ops : List (Finset α × Finset α)) (s : State) :
    runSequence ops s =
      transition (aggregate ops).1 (aggregate ops).2 s := by
  induction ops generalizing s with
  | nil =>
      simp [runSequence, aggregate, transition]
  | cons op rest ih =>
      change runSequence rest (transition op.1 op.2 s) =
        transition (op.1 ∪ (aggregate rest).1)
          (op.2 ∪ (aggregate rest).2) s
      rw [ih]
      exact transition_comp op.1 op.2 (aggregate rest).1 (aggregate rest).2 s

end RAIA.Phase08
