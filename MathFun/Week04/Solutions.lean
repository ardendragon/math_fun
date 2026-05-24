import Mathlib.Data.Set.Function
import Mathlib.Tactic.Ext

namespace MathFun.Week04.Solutions

variable {α β : Type*}

example (s t : Set α) : s ⊆ s ∪ t := by
  intro x hx
  exact Or.inl hx

example (s : Set α) : s ∩ s = s := by
  ext x
  constructor
  · intro hx
    exact hx.1
  · intro hx
    exact ⟨hx, hx⟩

example (f : α -> β) (u v : Set β) :
    f ⁻¹' (u ∪ v) = (f ⁻¹' u) ∪ (f ⁻¹' v) := by
  ext x
  rfl

example (f : α -> β) (s t : Set α) (h : s ⊆ t) : f '' s ⊆ f '' t := by
  intro y hy
  obtain ⟨x, hx, rfl⟩ := hy
  exact ⟨x, h hx, rfl⟩

example (f : α -> β) (hf : Function.Injective f) (s : Set α) :
    f ⁻¹' (f '' s) = s := by
  ext x
  constructor
  · intro hx
    obtain ⟨y, hy, hxy⟩ := hx
    have : y = x := hf hxy
    simpa [this] using hy
  · intro hx
    exact ⟨x, hx, rfl⟩

example (f : α -> β) (u v : Set β) (h : u ∩ v = ∅) :
    (f ⁻¹' u) ∩ (f ⁻¹' v) = ∅ := by
  ext x
  constructor
  · intro hx
    have huv : f x ∈ u ∩ v := ⟨hx.1, hx.2⟩
    rw [h] at huv
    exact huv
  · intro hx
    exact False.elim hx

end MathFun.Week04.Solutions
