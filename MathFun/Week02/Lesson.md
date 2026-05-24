# Week 2: Arithmetic And Automation

## Outcome

By the end of this week you should recognize several common arithmetic goal
shapes and choose an appropriate trusted tactic to prove them.

## Concepts

Formalization is not a contest to expand every arithmetic step by hand.
Mathlib includes proof-producing tactics suited to different structures:

- `norm_num` calculates explicit numeral expressions.
- `ring` normalizes polynomial identities.
- `linarith` combines linear equalities and inequalities over types such as
  `Real` or `Rat`.
- `nlinarith` handles useful nonlinear polynomial inequalities.
- `omega` solves Presburger arithmetic goals about `Nat` and `Int`.

The type matters. A fact about `Nat` may use `omega`, while an inequality
containing real variables is usually a `linarith` or `nlinarith` problem.

## Follow Along

1. Open `Examples.lean`; before each proof, predict which tactic matches its
   mathematical shape.
2. Replace `ring` temporarily with `norm_num` in the variable identity and
   inspect why the goal remains; then restore it.
3. Add your own closed `Nat` calculation and a polynomial identity below the
   examples.
4. Work through `Quiz.lean`, selecting tactics rather than copying examples.
5. Compare with `Solutions.lean`; a different short proof that Lean accepts is
   still a correct proof.

## Suggested Session

- 45 minutes: tactic categories and example experimentation.
- 45 minutes: write two original arithmetic examples.
- 90 minutes: guided and checkpoint quiz tasks.
- 30-60 minutes: challenge proof and review.

## Complete When

You can state why you used each arithmetic tactic and run:

```bash
lake env lean -E hasSorry MathFun/Week02/Quiz.lean
```

## Reference

Use Chapters 2 and 3 of
[Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)
for additional calculation and logical exercises.
