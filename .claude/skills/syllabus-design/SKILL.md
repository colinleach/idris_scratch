---
name: syllabus-design
description: Propose an ordered syllabus of concepts and concept exercises for the Exercism Idris track, based on the syllabi of other tracks. Use when asked to plan, outline, extend or reorder the Idris syllabus, or to decide which concept comes next.
---

# Syllabus design

This never starts from a blank sheet.
Many other tracks have a syllabus, and they are not all equally successful.

## Tracks to copy from, best first

Clones are under `../../exclones/<track>/`; read `config.json` (`concepts[]` and `exercises.concept[]`) and `concepts/`.

1. **Julia** and **R**: the user wrote most of these, so they show the user's style, and how they keep to one concept per exercise.
2. **OCaml**, in `../ocaml_scratch/`: a finished syllabus by the user, for the typed functional language closest to Idris that has one.
   `../j_scratch/`, whose skills these were adapted from, and `../scheme_scratch/` are finished too.
   Their `docs/learning-path-development/` show the planning documents.
3. **Lean**: the only other track with dependent types, proofs, monads and laziness, planned with one concept per exercise.
   All its exercises are `wip`, and tell one long story, so each needs a story that stands alone.
4. **Haskell**, **Elm**, **Gleam** and **F#**: small exercises for types, records, `Maybe` and results.
   Haskell's syllabus is short, and stops before type classes.

To see which tracks teach a concept, use the `find-concept-exercises` skill or `../../exclones/concept_exercises.md`.
The [Crash Course](https://idris2.readthedocs.io/en/latest/tutorial/index.html), *Functional Programming in Idris 2*, <https://github.com/idris-community/idris2-tutorial>, and the chapters of *Type-Driven Development with Idris* are good checks that nothing is missing.

## Rules

These are enforced by `bin/configlet lint` or are track policy:

- The first concept is `basics`, taught by an exercise named `lasagna` (not a longer name such as `lucians-luscious-lasagna`).
- Concepts and concept exercises are strictly 1:1, as in Julia, R, Scheme, Ballerina, OCaml and J: each exercise teaches exactly one concept, and each concept is taught by at most one exercise (none, if it is docs only).
- Every exercise except `lasagna` has one or more `prerequisites`, and each prerequisite must be a concept taught by some other exercise.
- The prerequisite graph has no cycles.
- Each exercise must be solvable with its own concept plus those up its prerequisite chain.

## Idris-specific constraints

- Everything must run on Idris 0.8.0 with the libraries listed under **Idris** in `CLAUDE.md`.
- `basics` needs: type signatures, which are compulsory; definitions and function application; `Integer` with `+`, `-` and `*`; comments; the `module` line and `export`; and holes, since the stubs are made of them.
- A missing case is a compile error, so pattern matching has to come before anything that takes a value apart.
- `Nat` and `Integer` are both everyday types with different rules, so they need separate concepts.
- The dependent types are what the language is for.
  Do not leave them all to the end: `Vect` and `Fin` need only generic types, natural numbers and implicit arguments.
- Proofs and quantities are checked by the compiler, not by tests, so each needs an exercise where a wrong answer does not compile and a right one is still worth running.
- The test runner reports one result for the whole run, and stops at the first hole, so exercises should stay short.

## What to produce

The plan lives in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`, which the other skills read.
Read it first, and propose changes to it rather than starting again.

1. Show the proposal as an ordered table with the columns: concept slug, exercise slug, prerequisites, source track/exercise to adapt.
2. Once the user agrees, or straight away if they asked not to be consulted, write it into the roadmap: one entry per concept, in syllabus order, in exactly this format, which the `flowchart` skill and `bin/check-prerequisites` parse:

   ```markdown
   ### `basics`

   - **Prerequisites**: None
   - **Teaches**: ...
   - **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): ...
   - **Note**: (only where needed)
   ```

   A concept without an exercise has `- **Concept Exercise**: None: docs only`.
   A concept whose docs are written has ` ✅` at the end of its heading.
   Do not change what an entry marked ✅ teaches without changing its docs to match.
   Record undecided choices under **Open questions**.
3. After changing the roadmap, run the `flowchart` skill to regenerate `docs/learning-path-development/flowchart.md`.
