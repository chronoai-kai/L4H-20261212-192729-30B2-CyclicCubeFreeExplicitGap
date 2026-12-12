import Mathlib

def ProjectiveCubeFree {G : Type} [AddCommMonoid G] (A : Finset G) : Prop :=
  ¬ ∃ x y z : G, x ∈ A ∧ y ∈ A ∧ z ∈ A ∧ x + y ∈ A ∧ x + z ∈ A ∧
    y + z ∈ A ∧ x + y + z ∈ A

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) [NeZero m], ¬ 3 ∣ m → ∀ A : Finset (ZMod m), ProjectiveCubeFree A →
      (A.card : ℝ) ≤ (2/3 - 1/2257) * m
