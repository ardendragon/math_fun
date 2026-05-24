import Mathlib.Data.Nat.Basic

namespace MathFun.Week01.Examples

-- `simp` knows standard simplification lemmas such as adding zero.
example (n : Nat) : n + 0 = n := by
  simp

-- An implication is proved by assuming its input.
example (P Q : Prop) (hP : P) (hPQ : P -> Q) : Q := by
  exact hPQ hP

-- A conjunction has two fields, and a new conjunction has two goals.
example (P Q : Prop) (h : P /\ Q) : Q /\ P := by
  constructor
  · exact h.2
  · exact h.1

-- `rw` substitutes equal terms in the goal.
example (x y : Nat) (h : x = y) : x + 1 = y + 1 := by
  rw [h]

-- `calc` exposes a mathematical chain of equalities.
example (a b c : Nat) (hab : a = b) (hbc : b = c) : a = c := by
  calc
    a = b := hab
    _ = c := hbc

end MathFun.Week01.Examples
