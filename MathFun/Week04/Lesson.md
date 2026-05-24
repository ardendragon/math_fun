# Week 4: Sets, Functions, And A Capstone

## Outcome

By the end of this week you should be able to prove elementary results about
sets, images, preimages, and injective functions in Mathlib.

## Concepts

In Lean, `Set α` behaves as a predicate on elements of type `α`: membership
`x ∈ s` is a proposition. As a result:

- To prove `s ⊆ t`, introduce an element and its membership in `s`, then prove
  its membership in `t`.
- To prove `s = t`, use `ext x` and prove membership equivalence for an
  arbitrary `x`.
- Membership in `s ∩ t` supplies both memberships; membership in `s ∪ t`
  supplies one of two alternatives.
- `f ⁻¹' u` contains inputs whose outputs lie in `u`.
- `f '' s` contains outputs accompanied by an input witness from `s`.

The capstone combines the preceding weeks: equality via extensionality,
logical unpacking of witnesses, and function injectivity.

## Follow Along

1. In `Examples.lean`, track how a set equality becomes an element-level
   proposition after `ext x`.
2. For the image example, point to the witness included in the proof term
   `⟨x, hx, rfl⟩`.
3. Work through `Quiz.lean` in order. The fifth exercise is the capstone:
   proving that an injective function loses no elements when a set is mapped
   forward and then pulled back.
4. Attempt the optional disjointness challenge, then compare all proofs with
   `Solutions.lean`.

## Suggested Session

- 60 minutes: sets, membership, and extensionality.
- 45 minutes: image/preimage and function examples.
- 90 minutes: quiz through the capstone.
- 30-60 minutes: challenge and course review.

## Complete When

You can narrate the element-by-element proof of the capstone and run:

```bash
lake env lean -E hasSorry MathFun/Week04/Quiz.lean
```

## Continue After This Course

Proceed through the sets and functions portions of
[Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/),
then choose a small theorem from an area of mathematics you know and attempt
to restate it before proving it.
