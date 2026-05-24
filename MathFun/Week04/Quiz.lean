import Mathlib.Data.Set.Function
import Mathlib.Tactic.Ext

namespace MathFun.Week04.Quiz

variable {α β : Type*}

-- Warm-up: membership in a union can be introduced from the left.
example (s t : Set α) : s ⊆ s ∪ t := by
  sorry

-- Guided: use `ext x`, then prove both membership implications.
example (s : Set α) : s ∩ s = s := by
  sorry

-- Guided: unpack membership in the preimage.
example (f : α -> β) (u v : Set β) :
    f ⁻¹' (u ∪ v) = (f ⁻¹' u) ∪ (f ⁻¹' v) := by
  sorry

-- Checkpoint: supply an image witness.
example (f : α -> β) (s t : Set α) (h : s ⊆ t) : f '' s ⊆ f '' t := by
  sorry

-- Capstone: use injectivity after unpacking the two image witnesses.
example (f : α -> β) (hf : Function.Injective f) (s : Set α) :
    f ⁻¹' (f '' s) = s := by
  sorry

-- Challenge: express and prove preservation of disjointness under preimage.
example (f : α -> β) (u v : Set β) (h : u ∩ v = ∅) :
    (f ⁻¹' u) ∩ (f ⁻¹' v) = ∅ := by
  sorry

end MathFun.Week04.Quiz
