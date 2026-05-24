# Week 3: Predicates And Quantifiers

## Outcome

By the end of this week you should translate simple quantified mathematical
claims into Lean and prove existential statements by providing witnesses.

## Concepts

A predicate is a property of an object, such as `IsOdd n`. The expression
`∀ n, P n` says that every `n` has property `P`; after introducing or choosing
a particular `n`, a universal hypothesis can be applied to it. The expression
`∃ n, P n` asks for a witness and a proof that the witness has the property.

This week defines a small predicate in each source file:

```lean
def IsOdd (n : Nat) : Prop := ∃ k : Nat, n = 2 * k + 1
```

To prove it, use `unfold IsOdd`, `use` a witness, and finish the resulting
numeric equality. To use an existing existential hypothesis, `obtain
⟨k, hk⟩ := h` reveals the witness and its defining fact.

## Follow Along

1. Work through `Examples.lean` and identify the witness in each existential
   proof.
2. Write on paper the Lean statement for: "there exists a natural number
   larger than 20" and then check it in Lean.
3. In `Quiz.lean`, prove the concrete existence tasks before handling the
   general `IsOdd (n + 2)` claim.
4. Attempt the parity challenge after reviewing what each existential
   hypothesis gives you as an equation.

## Suggested Session

- 45 minutes: quantifier statements and witness examples.
- 45 minutes: translate three informal claims into Lean.
- 90 minutes: quiz through the checkpoints.
- 45-60 minutes: parity challenge and solution comparison.

## Complete When

You can distinguish supplying a witness (`use`) from extracting one
(`obtain`), and this command succeeds:

```bash
lake env lean -E hasSorry MathFun/Week03/Quiz.lean
```

## Reference

Read the logic material in
[Mathematics in Lean, Chapter 3](https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html).
