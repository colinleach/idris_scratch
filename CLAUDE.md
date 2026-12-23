# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A private hard fork of the Exercism Idris track, used for experimentation, mainly to develop a concept syllabus: the track has practice exercises only, and upstream has no concepts or concept exercises.
Work goes directly on `main`; there is no PR workflow here, and no `.github/` (so no CI runs on push).

The order of work differs from the other forks (the user's decision, 2026-12-23): first the syllabus, then the docs of every concept, and the concept exercises only later, when the user asks for them.
Commit and push new content at each stage without asking, for example after each concept or small group of concepts.
Leave out changes that you did not make, and mention them.

Related directories:

| Path | What it is |
| ---- | ---------- |
| `../j_scratch/`, `../ocaml_scratch/` | the same kind of fork for J and OCaml, with finished syllabi; the skills here are adapted from J's |
| `../d_scratch/`, `../free-pascal_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../fortran_scratch/` | the same kind of fork for other languages |
| `../../exclones/` | read-only clones of every Exercism track, with indexes of their concept exercises; `idris/` is upstream |

The test runner is `exercism/idris-test-runner` on GitHub; there is no local clone, but the scripts below use the Docker image of the same name.
Edit only this repository unless asked to work on another.

## Commands

Idris 2, version 0.8.0, is installed locally with Pack, and the test runner has the same version, a few commits apart.

```sh
# Compile and run every example in the concept docs: all of them, some concepts, or single files
bin/check-concept-docs [-j N] [--docker] [-v] [CONCEPT | FILE.md ...]

# Check that every link in the docs of concepts and concept exercises loads, and that anchors exist
bin/check-links [CONCEPT | EXERCISE ...]

# Create the build files and metadata of a concept exercise, and add it to config.json
bin/new-concept-exercise CONCEPT NAME BLURB [FORKED_FROM ...]

# Check concept exercises in full: exemplar, stub, examples in the instructions, and trial solutions
# (DIR/<slug>/ok*.idr should pass, and bad*.idr should fail)
bin/check-concept-exercise [-j N] [--trials DIR] [<slug> ...]

# Run an exercise's tests in the real test runner, on its example (practice) or exemplar (concept),
# on another solution, or on the stub; works in a temporary directory
bin/test-exercise exercises/practice/<slug> [SOLUTION.idr | --stub]

# Test the example solutions of all practice exercises, or of some, in the test runner's image
bin/test [<slug> ...]

# Exercism configlet (fetch with bin/fetch-configlet if missing; it is gitignored)
bin/configlet lint
bin/configlet uuid
bin/configlet fmt -e <slug>
bin/configlet generate

# After changing prerequisites: check config.json against the roadmap, and the concept- link rules
bin/check-prerequisites [--strict] [--quiet]

# Regenerate the Mermaid concept tree from the syllabus roadmap (the `flowchart` skill)
python3 .claude/skills/flowchart/generate_flowchart.py [--check] [--verbose]
```

For a quick trial, pipe expressions into `idris2 -p contrib --no-banner --no-color FILE.idr`, in the scratchpad: Idris writes a `build/` directory next to the source.

## Idris

The language is Idris 2; old books and many web pages describe Idris 1, which differs.
The test runner has no network, and builds the solution with `base`, `contrib` and `tester`; `prelude` is always there.
A solution may use `base` and `contrib`.

Write idiomatic Idris: 2-space indentation, `camelCase` for functions, `PascalCase` for types, constructors and modules, and pattern matching rather than partial functions.

### Traps

All of these were checked on Idris 0.8.0. They matter in docs, exemplars and tests alike.

- Always write a type signature. Idris infers the types of some simple definitions, but not after `export`, nor for a function that matches on patterns.
- Every top-level definition must come above its first use, or be in a `mutual` block.
- `open` and `proof` are keywords too, so do not use them as names in docs, not even in backticks.
- A function that does not cover every case is an **error**, not a warning, unless it is marked `partial`.
  One that may not terminate is accepted, unless it is marked `total`.
- `-` needs the interface `Neg`, which `Nat` does not have: use `minus`, which stops at `0`.
- `/` is only for `Double`. `div` and `mod` on `Integer` give a remainder that is never negative: `div (-7) 2` is `-4`, `mod (-7) 2` is `1`, and `div 7 (-2)` is `-3`.
- There is no implicit conversion between number types: use `cast`. `cast` from `Double` to `Integer` truncates, and `cast "ab"` to `Integer` is `0`.
- A bare integer literal at the REPL is an `Integer`; elsewhere its type comes from the context.
  A bare `0.1 + 0.2` at the REPL is an error, since the `+` settles on `Integer`: write `the Double (0.1 + 0.2)`.
- `pow` works on `Double`; `power` is for `Nat`.
- `[1, 2]` may be a `List`, a `Vect` or another type with `Nil` and `::`, so an expression is ambiguous if more than one of them is imported and nothing settles the type.
- `total`, `partial`, `covering`, `prefix`, `failing` and `parameters` are among the keywords, so none of them can name a parameter; the error is only `Couldn't parse declaration.`
- `area 3 -4` is a subtraction: write `area 3 (-4)`.
- A lower-case name in a type signature that is not defined is an implicit argument, so a misspelled type such as `integer` gives a confusing error.
  A lower-case constant used in a type is taken as a new variable, too: start its name with a capital letter, or qualify it.
- The search for an `auto` proof stops at a depth of 50, so `LTE 130 130` is not found.
  A module that calls a function with such an argument has to import the module of the proof itself, such as `Data.Nat`.
- After matching on a linear tuple or list, its parts are not linear any more: use a data type whose constructor has `(1 x : a)` arguments.
- `>>` needs a first step with the result `()`: write `>>= \_ =>` after any other.
- `export` hides the definition of a function from the type checker in other modules, and the constructors of a type; `public export` shows them.
- `Data.SortedMap` and `Data.SortedSet` are in `base`; `System.Random` is in `contrib`.

## Exercise layout

Each exercise is a directory, where `<Pascal>` is the slug in `PascalCase`:

- `src/<Pascal>.idr`: the student's solution (`files.solution`), `module <Pascal>`, with every tested name marked `export` or `public export`.
- `test/src/Main.idr`: the tests (`files.test`), a `List Test` for the package `tester`.
- `<slug>.ipkg`, `pack.toml` and `test/test.ipkg`: the build files, copied from another exercise and renamed.
- `example/<Pascal>.idr` (practice) or `.meta/Exemplar.idr` (concept): the reference solution.
- `.meta/config.json` (files and authors), `.meta/tests.toml` (practice only), `.meta/design.md` (concept only) and `.docs/`.

`exercises/concept/lasagna/` is the model for the concept exercises.

### The test runner

It writes `results.json` **version 1**: one status for the whole run, and one message, with no results for each test and no `task_id`.

- A compile error anywhere gives `error`, with the compiler's message.
- A failed test gives `fail`, with everything that the test program printed.
- **A hole that is reached stops the whole program**: the run is a `fail`, and the message starts with `Encountered unimplemented hole Lasagna.preparationTime_rhs`.
  `test "..." (assertEq actual expected)` evaluates `actual` while the list of tests is being built, so one hole hides every result.
  The tests of concept exercises use a helper with a `Lazy` argument instead, `testEq` in `lasagna`, so that the results of the tasks before the hole are shown.
  For an action, `testIO` in `election-day` does the same.
- **The tests cannot supply input or capture output**, so functions in `IO` that speak or listen take the actions to use as arguments, as in `riddle-guardian`.
- What a module hides can be tested with a `failing` block, as in `secure-treasure-chest`, the only exercise whose stub gives `error`: its first task is to choose the modifiers.

## Writing Markdown docs

These rules apply to concept docs, exercise docs and other Markdown in the track. Exercism's guide is at <https://exercism.org/docs/building/markdown>.

- Use "ventilated prose": one sentence per line, so diffs show only the sentences that changed.
- No trailing spaces.
- Put a blank line before and after every heading and every list.
- Give every document a level-1 heading (`# ...`), and go down only one heading level at a time.
- Use reference-style links (`[text][label]`, with `[label]: url` at the bottom of the file), not inline links. Give each label a prefix that says what kind of link it is:
  - `ref-docs-` for the Idris 2 documentation, <https://idris2.readthedocs.io/en/latest/>;
  - `ref-api-` for the library docs, such as <https://idris-lang.github.io/Idris2/base/docs/Data.List.html>;
  - `ref-tutorial-` for *Functional Programming in Idris 2*, <https://github.com/idris-community/idris2-tutorial>;
  - `ref-paper-` for papers about Idris;
  - `wiki-` for Wikipedia pages;
  - `concept-` for links to other concepts in this syllabus;
  - `web-` for any other web page.

### Code in docs

`bin/check-concept-docs` compiles and runs every code block marked `idris`, so there are three kinds:

- **Definitions**: source code, with type signatures, and with any `import` line it needs.
  All the definition blocks of a file are joined into one module, so each name is defined once, and above its first use.
- **Expressions** typed at the REPL, with the result exactly as Idris prints it:

  ```idris
  area 3 4 -- => 12
  ```

  Lines of output from `:exec` follow on lines of their own, each starting with `-- => `.
- **Mistakes**, with part of the compiler's message:

  ```idris
  oops : Integer
  oops = "three" -- Error: Can't find an implementation for FromString Integer.
  ```

Mark anything that cannot be checked, such as a longer error message, a shell command, or a stub, as `text`, `shell` or another language.

### Wording

Everything students read avoids contractions: write "cannot", "is not" and "you will", not "can't", "isn't" and "you'll".
They confuse students with weaker English.
Possessives, such as "the list's length", are fine, and so are the compiler's own messages.

Use Idris's own terms, and explain each one where it is first taught: *hole*, *implicit argument*, *interface* and *implementation* (not "type class" and "instance"), *data constructor* and *type constructor*, *total* and *covering*, *quantity*, *erased*.

### Links between concepts

When a concept's docs mention another concept of this syllabus by name, link the mention with a `concept-` label and the concept's URL on the Exercism website:

```markdown
The [Maybe concept][concept-maybe] covers values that may be missing.

[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
```

These links stay broken until the track is published, which is fine.
Link every mention, not only the first; define each label once per file.

- In `introduction.md`, link only concepts the student has already met: those up the concept's prerequisite chain.
- In `about.md`, forward links to later concepts and links to docs-only concepts are also fine.
- In an exercise's `.docs/hints.md`, link mentions of concepts too, but only those up the exercise's prerequisite chain.

## Concepts and concept exercises

The plan for the syllabus is `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, written with the `syllabus-design` skill; keep it in step with `concepts/` and `config.json`.
A ✅ there means that the concept's **docs** are written; whether its exercise exists is recorded only in `config.json`.
`docs/learning-path-development/STATUS.md` records decisions made outside the roadmap, open questions and deferred work; keep it up to date.
The syllabus is strictly one concept per concept exercise.

- `concepts/<slug>/` holds `about.md`, `introduction.md`, `links.json` and `.meta/config.json`; each concept also needs an entry in the top-level `concepts[]`.
- `exercises/concept/<slug>/` will have the files above, plus `.docs/` (`introduction.md`, `instructions.md` and `hints.md`) and `.meta/design.md`.
- An exercise's `.docs/introduction.md` is generated from `.docs/introduction.md.tpl` by `bin/configlet generate -e <slug> -u -y`, which pulls in the concept's `introduction.md`.
  Never edit it by hand; rerun the command after changing the concept's introduction.

## Finishing a task

Before finishing, look at `git status` and `git diff` (untracked files do not show in `git diff`), and run the checks that fit the change.
Report which checks ran and their results, and which could not run; never claim that a check passed if it did not run.
