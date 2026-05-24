import Mathlib.Data.Nat.Basic

namespace MathFun.Week01.Quiz

/-!
Replace each `sorry` with a proof. Keep VS Code's Lean InfoView visible:
it shows the current goals when your cursor is inside a proof.
-/

-- Warm-up: try `simp`.
example (m : Nat) : 0 + m = m := by
  sorry

-- Guided: introduce the assumption, then use it.
example (P : Prop) : P -> P := by
  sorry

-- Guided: `constructor` splits the goal into its two parts.
example (P Q : Prop) (hP : P) (hQ : Q) : P /\ Q := by
  sorry

-- Checkpoint: use the fields of `h` to change the order.
example (P Q R : Prop) (h : P /\ Q /\ R) : R /\ P := by
  sorry

-- Checkpoint: use rewriting or a `calc` block.
example (a b c : Nat) (hab : a = b) (hbc : b = c) : a + 2 = c + 2 := by
  sorry

-- Challenge: combine implication and conjunction.
example (P Q R : Prop) (hPQ : P -> Q) (hPR : P -> R) : P -> Q /\ R := by
  sorry

end MathFun.Week01.Quiz
