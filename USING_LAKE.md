# Using Lake In This Course

Lake is Lean's project manager and build tool. You do not prove theorems
*with* Lake; you use it to make sure Lean sees this project's chosen Lean
version, Mathlib dependency, and compiled files.

## Mental Model

This repository has two small configuration files:

- `lean-toolchain` tells `elan` which Lean compiler version to use.
- `lakefile.toml` tells Lake that this project depends on Mathlib and that
  `MathFun` is the local Lean library.

When a lesson begins with an import such as:

```lean
import Mathlib.Tactic.Ring
```

Lake makes the Mathlib module available from the local `.lake/packages`
directory. VS Code's Lean extension uses the same project information when it
checks your proof interactively.

## Commands You Need During This Course

Run commands from the directory containing `lakefile.toml`.

Check all completed examples and instructor solutions:

```bash
lake build
```

Check a quiz while you are working; remaining `sorry` placeholders are
reported as warnings:

```bash
lake env lean MathFun/Week01/Quiz.lean
```

Check that a finished quiz has no remaining `sorry` placeholders:

```bash
lake env lean -E hasSorry MathFun/Week01/Quiz.lean
```

Use `Week02`, `Week03`, or `Week04` in the filename as you advance.

## Setup Commands Versus Routine Commands

These are setup or maintenance commands, not commands you need for each
exercise:

```bash
lake update
lake exe cache get
```

- `lake update` fetches the dependency versions specified by the project.
  Run it when first preparing a fresh copy of this repository or after the
  project intentionally changes its dependencies.
- `lake exe cache get` downloads precompiled Mathlib artifacts. It makes
  broad Mathlib work faster, but can consume several gigabytes of disk.

Your routine work is editing `.lean` files in VS Code and using `lake build`
or `lake env lean ...` when you want an explicit command-line check.

## What `.lake` Contains

Lake creates `.lake` automatically. It contains:

```text
.lake/
  packages/   downloaded dependencies, including Mathlib
  build/      compiled files for this course
```

For this project, most disk usage may be inside
`.lake/packages/mathlib/.lake/build`, the compiled Mathlib cache downloaded by
`lake exe cache get`. It is not student work and is not committed to Git.

If disk space is needed, `.lake` can be deleted. The lesson source files
remain, but the project must fetch/build dependencies again before Lean can
check files:

```bash
rm -rf .lake
lake update
lake build
```

Do not run `lake exe cache get` again unless you choose the faster,
larger-disk-usage Mathlib setup.

## After This Course

You can extend this project with new files under `MathFun/` and reuse its
dependency setup. This is the simplest route for early independent work.

For a separate Mathlib project, create a new directory and initialize it with
the Mathlib project template:

```bash
mkdir my_formalization
cd my_formalization
lake +leanprover-community/mathlib4:lean-toolchain init . math
lake build
code .
```

Each project keeps its own `.lake` directory and pins its own toolchain and
Mathlib revision. A future course or research project may therefore download
or build its own compatible artifacts.
