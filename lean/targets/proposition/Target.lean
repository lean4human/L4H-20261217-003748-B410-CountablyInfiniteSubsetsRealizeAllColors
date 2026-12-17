import Mathlib

open Cardinal

universe u

def wishpool_target_prop : Prop :=
  let κ : Cardinal.{u} := Order.succ (2 ^ ℵ₀)
  ∀ (m : Type u) [Infinite m],
    ∃ color : {s : Set m // Cardinal.mk ↥s = ℵ₀} → κ.out,
      ∀ X : Set m, Cardinal.mk ↥X = κ →
        ∀ i : κ.out,
          ∃ s : {s : Set m // Cardinal.mk ↥s = ℵ₀}, s.val ⊆ X ∧ color s = i
