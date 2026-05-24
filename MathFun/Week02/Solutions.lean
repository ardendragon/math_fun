import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic

namespace MathFun.Week02.Solutions

example : (6 : Nat) * 7 = 42 := by
  norm_num

example (x : Rat) : (x + 1) * (x - 1) = x ^ 2 - 1 := by
  ring

example (x y : Real) (h : x + 4 <= y) : x <= y := by
  linarith

example (m n : Nat) (h : m <= n) : m <= n + 5 := by
  omega

example (n : Nat) (h : n < 3) : n = 0 \/ n = 1 \/ n = 2 := by
  omega

example (x : Real) : 2 * x <= x ^ 2 + 1 := by
  nlinarith [sq_nonneg (x - 1)]

end MathFun.Week02.Solutions
