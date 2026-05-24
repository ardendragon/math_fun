# Local Setup On macOS

This project was created as a Mathlib-backed Lean project on Apple Silicon
macOS. The project pins its own compatible Lean/Mathlib version in
`lean-toolchain` and `lakefile.toml`; do not replace that version just to make
the installed global default newer or older.

After installing the tools, read [USING_LAKE.md](USING_LAKE.md) for the
student workflow and an explanation of the `.lake` directory.

## Tools

Install Git and Homebrew if they are not already present, then install VS Code:

```bash
brew install --cask visual-studio-code
```

Install `elan`, Lean's version manager:

```bash
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh
source "$HOME/.elan/env"
```

Install the official Lean extension for VS Code:

```bash
code --install-extension leanprover.lean4
```

For a new terminal session, `lean`, `lake`, and `elan` should be found through
the PATH configured by the installer:

```bash
elan --version
lean --version
lake --version
```

## Prepare This Project

From this repository root, download the pinned dependencies and compiled
Mathlib cache, then build the course modules:

```bash
lake update
lake exe cache get
lake build
code .
```

The full Mathlib compiled cache can use several gigabytes. It is optional for
this beginner course: omit `lake exe cache get` to use less disk and allow
Lean to build only modules needed by these lessons. Keep the cache if you want
fast access to broader Mathlib material for later formalization work.
Once VS Code opens, select a line inside
`MathFun/Week01/Examples.lean`. The Lean InfoView should show the active
context or indicate that there are no remaining goals.

## Troubleshooting

- If `lake` or `lean` is not found, run `source "$HOME/.elan/env"` or open a
  new terminal window.
- If VS Code does not show Lean feedback, confirm the `Lean 4` extension by
  `leanprover` is enabled, then use **Developer: Reload Window**.
- If imports such as `Mathlib` cannot be resolved, open the entire repository
  root rather than an individual file, then rerun `lake update` and
  `lake exe cache get`.
- If you want to ensure a quiz is fully finished, run:

  ```bash
  lake env lean -E hasSorry MathFun/Week01/Quiz.lean
  ```

  A deliberate `sorry` is accepted during practice but rejected by this
  completion check.
