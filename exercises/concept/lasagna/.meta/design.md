# Design

## Goal

Teach the `basics` concept: enough Idris to understand the file of an Exercism exercise, and to complete its functions.

## Learning objectives

- Define a value.
- Define a function with one or more parameters, whose right-hand side is an expression.
- Use `+`, `-` and `*` on `Integer` values.
- Use a value and call a function defined earlier in the file.
- Read a type such as `Integer -> Integer -> Integer`.
- Replace a hole with working code.

## Out of scope

- Writing type signatures: the stub gives them all, since the tests need them to compile.
- Division, and number types other than `Integer`, which belong to the `numbers` concept.
- Booleans, comparisons and conditionals.
- `let` and `where`, which belong to the `local-definitions` concept.
- Partial application and modules, which the concept's `about.md` only mentions.

## Concepts

- `basics`: definitions with a type signature, functions, `Integer` arithmetic, comments, holes, and the exercise file.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- The tests use a helper, `testEq`, which delays the evaluation of the tested expression until its test runs.
  Without it, one hole anywhere would stop the program before it printed any results.
- The expected oven time is 40 minutes, as on most tracks; `julia/lasagna` uses 60.
- The order of tasks 2 and 3 is that of most tracks; `julia/lasagna` has them the other way round.
