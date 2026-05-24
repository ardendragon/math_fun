import Mathlib.Tactic.NormNum

namespace MathFun.Week03.Solutions

/-- `IsOdd n` means `n` is one more than twice a natural number. -/
def IsOdd (n : Nat) : Prop := ∃ k : Nat, n = 2 * k + 1

example : ∃ n : Nat, n + 3 = 8 := by
  use 5

example : IsOdd 7 := by
  unfold IsOdd
  use 3

example (P : Nat -> Prop) (h : ∀ n, P n) : ∀ m, P (m + 1) := by
  intro m
  exact h (m + 1)

example (n : Nat) (h : IsOdd n) : IsOdd (n + 2) := by
  obtain ⟨k, hk⟩ := h
  unfold IsOdd
  use k + 1
  omega

example (n : Nat) (h : IsOdd n) : ∃ m : Nat, IsOdd m /\ m = n + 2 := by
  obtain ⟨k, hk⟩ := h
  use n + 2
  constructor
  · unfold IsOdd
    use k + 1
    omega
  · rfl

example (n : Nat) (h : IsOdd n) : ¬ (∃ k : Nat, n = 2 * k) := by
  obtain ⟨j, hj⟩ := h
  intro heven
  obtain ⟨k, hk⟩ := heven
  omega

end MathFun.Week03.Solutions
