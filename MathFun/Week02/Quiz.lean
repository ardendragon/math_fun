import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic

namespace MathFun.Week02.Quiz

-- Warm-up: evaluate the closed arithmetic statement.
example : (6 : Nat) * 7 = 42 := by
  sorry

-- Guided: this is a polynomial identity; try `ring`.
example (x : Rat) : (x + 1) * (x - 1) = x ^ 2 - 1 := by
  sorry

-- Guided: use linear arithmetic hypotheses.
example (x y : Real) (h : x + 4 <= y) : x <= y := by
  sorry

-- Checkpoint: reason about natural-number inequalities.
example (m n : Nat) (h : m <= n) : m <= n + 5 := by
  sorry

-- Checkpoint: combine a numeric bound with arithmetic.
example (n : Nat) (h : n < 3) : n = 0 \/ n = 1 \/ n = 2 := by
  sorry

-- Challenge: prove an inequality after expanding a square.
example (x : Real) : 2 * x <= x ^ 2 + 1 := by
  sorry

end MathFun.Week02.Quiz
