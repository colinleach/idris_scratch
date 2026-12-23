# Design

## Goal

Teach the `local-definitions` concept: naming the steps of a calculation, with `let` or with `where`.

## Learning objectives

- Name one or more steps of a calculation with `let ... in`.
- Name a step with `where`, and give it a type signature.
- Use the parameters of the outer function in a local definition.
- Indent both forms correctly.

## Out of scope

- Shadowing, and choosing between `let` and `where`, which only the concept's `about.md` covers.
- Pattern matching in local definitions.

## Concepts

- `local-definitions`: `let` and `where`.

## Prerequisites

- `conditionals`: choosing the price of a crate.
- `numbers`: `div`.

## Notes for maintainers

- Every task can be solved without `let` and `where`, and the tests cannot tell.
  Tasks 2 and 3 are written so that a solution without them repeats itself.
- `lean/expedition-rations` is part of a longer story, so this version has an opening of its own.
