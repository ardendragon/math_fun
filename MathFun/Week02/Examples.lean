import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Real.Basic

namespace MathFun.Week02.Examples

-- `norm_num` proves concrete numerical calculations.
example : (17 : Nat) + 25 = 42 := by
  norm_num

-- `ring` proves polynomial identities in commutative rings.
example (x y : Rat) : (x + y) ^ 2 = x ^ 2 + 2 * x * y + y ^ 2 := by
  ring

-- `linarith` uses linear hypotheses over ordered rings such as the reals.
example (x y : Real) (h : x <= y) : x + 3 <= y + 3 := by
  linarith

-- `omega` is effective for linear natural-number and integer reasoning.
example (n : Nat) : n <= n + 4 := by
  omega

example (a b : Int) (h : a + 2 <= b) : a < b := by
  omega

end MathFun.Week02.Examples
