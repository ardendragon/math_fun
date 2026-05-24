import Mathlib.Tactic.NormNum

namespace MathFun.Week03.Quiz

/-- `IsOdd n` means `n` is one more than twice a natural number. -/
def IsOdd (n : Nat) : Prop := ∃ k : Nat, n = 2 * k + 1

-- Warm-up: supply the correct witness.
example : ∃ n : Nat, n + 3 = 8 := by
  sorry

-- Guided: unfold `IsOdd`, then give a witness.
example : IsOdd 7 := by
  sorry

-- Guided: introduce a number before specializing `h`.
example (P : Nat -> Prop) (h : ∀ n, P n) : ∀ m, P (m + 1) := by
  sorry

-- Checkpoint: unpack the witness and reuse it.
example (n : Nat) (h : IsOdd n) : IsOdd (n + 2) := by
  sorry

-- Checkpoint: witness the next odd number and prove both required facts.
example (n : Nat) (h : IsOdd n) : ∃ m : Nat, IsOdd m /\ m = n + 2 := by
  sorry

-- Challenge: an odd number is not even in the stated representation.
example (n : Nat) (h : IsOdd n) : ¬ (∃ k : Nat, n = 2 * k) := by
  sorry

end MathFun.Week03.Quiz
