# Learning Lean For Mathematics

This is a four-week local Lean 4 course for a learner who already knows
ordinary mathematical reasoning and wants to begin formalizing it. It uses
[Mathlib](https://github.com/leanprover-community/mathlib4), the mathematical
library used for practical Lean formalization.

Each week is designed for about three to five hours:

| Week | Theme | Primary skills |
| --- | --- | --- |
| 1 | Goals and basic logic | `exact`, `intro`, `constructor`, `rw`, `simp`, `calc` |
| 2 | Arithmetic automation | `norm_num`, `ring`, `linarith`, `omega`, `nlinarith` |
| 3 | Predicates and quantifiers | `∀`, `∃`, `use`, `obtain`, `unfold` |
| 4 | Sets and functions | `Set`, `⊆`, `ext`, image, preimage, injectivity |

## Start Here

1. Follow [SETUP.md](SETUP.md) to confirm Lean and VS Code work locally.
   Read [USING_LAKE.md](USING_LAKE.md) when you want to understand how this
   project finds Mathlib, builds files, and uses disk space.
2. Open this directory in VS Code:

   ```bash
   code .
   ```

3. For the current week, read `MathFun/WeekNN/Lesson.md` and keep
   `Examples.lean` open beside it.
4. Work in `Quiz.lean`. Put the cursor inside a proof to inspect the goal in
   Lean InfoView, and replace each `sorry` with your proof.
5. Only after attempting the quiz, compare with `Solutions.lean`.

## How To Check Work

The project build checks all example and solution modules:

```bash
lake build
```

A quiz intentionally compiles with `sorry` while it is in progress. When one
week is complete, require Lean to reject any remaining unfinished proof:

```bash
lake env lean -E hasSorry MathFun/Week01/Quiz.lean
```

Change `Week01` to the week being checked.

## Course Files

Every weekly directory contains:

- `Lesson.md`: concepts, sequence, references, and completion targets.
- `Examples.lean`: runnable examples to inspect and alter while learning.
- `Quiz.lean`: guided exercises, checkpoints, and a challenge.
- `Solutions.lean`: complete proofs, separate from student work.

Lean reports progress immediately in VS Code. An error is part of the working
loop: read the remaining goal, make one small edit, and see what changed.

## Tools You Are Learning

- `Lean` checks definitions and proofs in `.lean` files.
- `Mathlib` supplies mathematical definitions, theorems, and tactics.
- `elan` selects the Lean version specified by this project.
- `Lake` manages this project, downloads dependencies such as Mathlib, and
  builds or checks Lean files in the correct environment.

For the detailed Lake workflow, including `.lake` disk usage and starting a
later project, read [USING_LAKE.md](USING_LAKE.md).

## Further Reading

- [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)
- [Theorem Proving in Lean 4](https://docs.lean-lang.org/theorem_proving_in_lean4/)
- [Mathlib documentation](https://leanprover-community.github.io/mathlib4_docs/)
- [Natural Number Game](https://adam.math.hhu.de/#/g/leanprover-community/nng4)
