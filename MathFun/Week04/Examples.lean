import Mathlib.Data.Set.Function
import Mathlib.Tactic.Ext

namespace MathFun.Week04.Examples

variable {α β : Type*}

-- Set membership in an intersection is a conjunction.
example (s t : Set α) : s ∩ t ⊆ s := by
  intro x hx
  exact hx.1

-- Extensionality turns set equality into element-wise membership.
example (s t : Set α) : s ∩ t = t ∩ s := by
  ext x
  constructor
  · intro hx
    exact ⟨hx.2, hx.1⟩
  · intro hx
    exact ⟨hx.2, hx.1⟩

-- Preimages preserve intersections by reduction of membership.
example (f : α -> β) (u v : Set β) : f ⁻¹' (u ∩ v) = (f ⁻¹' u) ∩ (f ⁻¹' v) := by
  ext x
  rfl

-- Every point of a set maps into the image of that set.
example (f : α -> β) (s : Set α) : s ⊆ f ⁻¹' (f '' s) := by
  intro x hx
  exact ⟨x, hx, rfl⟩

-- Injectivity converts equality of outputs into equality of inputs.
example (f : α -> β) (hf : Function.Injective f) {a b : α}
    (h : f a = f b) : a = b := by
  exact hf h

end MathFun.Week04.Examples
