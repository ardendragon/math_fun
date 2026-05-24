import Mathlib.Data.Nat.Basic

namespace MathFun.Week01.Solutions

example (m : Nat) : 0 + m = m := by
  simp

example (P : Prop) : P -> P := by
  intro hP
  exact hP

example (P Q : Prop) (hP : P) (hQ : Q) : P /\ Q := by
  constructor
  · exact hP
  · exact hQ

example (P Q R : Prop) (h : P /\ Q /\ R) : R /\ P := by
  constructor
  · exact h.2.2
  · exact h.1

example (a b c : Nat) (hab : a = b) (hbc : b = c) : a + 2 = c + 2 := by
  rw [hab, hbc]

example (P Q R : Prop) (hPQ : P -> Q) (hPR : P -> R) : P -> Q /\ R := by
  intro hP
  exact ⟨hPQ hP, hPR hP⟩

end MathFun.Week01.Solutions
