import Mathlib.Tactic.NormNum

namespace MathFun.Week03.Examples

/-- `IsDouble n` records an explicit natural-number half of `n`. -/
def IsDouble (n : Nat) : Prop := ∃ k : Nat, n = 2 * k

-- An existential proof supplies a witness and verifies it.
example : IsDouble 10 := by
  unfold IsDouble
  use 5

-- A universally quantified hypothesis can be specialized.
example (P : Nat -> Prop) (h : ∀ n, P n) : P 4 := by
  exact h 4

example : ∃ n : Nat, n > 10 := by
  use 11
  norm_num

-- Taking apart an existential exposes its witness.
example (n : Nat) (h : IsDouble n) : IsDouble (n + 2) := by
  obtain ⟨k, hk⟩ := h
  unfold IsDouble
  use k + 1
  omega

end MathFun.Week03.Examples
