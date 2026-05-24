# Week 1: Goals And Basic Logic

## Outcome

By the end of this week you should be able to read a Lean goal, prove simple
implications and conjunctions, and transform equality goals with rewriting.

## Concepts

Lean checks a theorem by checking a term of the theorem's type. For a
proposition, that term is a proof. In tactic mode, introduced by `by`, each
tactic changes the goal until nothing remains.

```lean
example (P : Prop) : P -> P := by
  intro hP
  exact hP
```

Here `intro hP` changes the goal from `P -> P` to `P`, with `hP : P` available
as a hypothesis. `exact hP` closes that goal.

The week's proof moves are:

- `exact h`: finish a goal already provided by a hypothesis or expression.
- `intro h`: assume the input of an implication or universal statement.
- `constructor`: split a conjunction goal into two goals.
- `rw [h]`: replace equals by equals.
- `simp`: apply routine simplifications.
- `calc`: write a readable chain of equalities.

## Follow Along

1. Open `Examples.lean` and place the cursor after each tactic; observe how
   InfoView changes.
2. Change an `exact` proof to an intentionally incorrect hypothesis and read
   the mismatch, then undo the edit.
3. In a scratch area at the bottom of `Examples.lean`, reproduce the
   implication and conjunction examples without looking.
4. Open `Quiz.lean` and replace its `sorry` terms in order.
5. Check your work against `Solutions.lean` only after the checkpoints.

## Suggested Session

- 30 minutes: project/InfoView orientation and reading examples.
- 45 minutes: rewrite each example yourself.
- 60-90 minutes: warm-up and guided quiz proofs.
- 45-60 minutes: checkpoints, challenge, and solution comparison.

## Complete When

You can explain what the goal and hypotheses are for each quiz exercise and
this command succeeds without unfinished proofs:

```bash
lake env lean -E hasSorry MathFun/Week01/Quiz.lean
```

## Reference

Read the introductions to tactic proofs and propositions in
[Theorem Proving in Lean 4](https://docs.lean-lang.org/theorem_proving_in_lean4/).
