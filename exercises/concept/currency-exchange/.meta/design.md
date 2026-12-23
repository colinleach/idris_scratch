# Design

## Goal

Teach the `numbers` concept: the types `Integer` and `Double`, their division, and converting between them.

## Learning objectives

- Tell an `Integer` from a `Double`, in types and in results.
- Divide one `Double` by another with `/`.
- Use `div` and `mod` on `Integer` values.
- Convert between the types with `cast`.

## Out of scope

- Comparisons and `if`, which belong to the `conditionals` concept.
- `Nat`, `floor` and `ceiling`, which the introduction covers, but no task needs.
- The fixed-width types, `the` and rounding errors, which only the concept's `about.md` covers.

## Concepts

- `numbers`: `Integer` and `Double`, their operators, and `cast`.

## Prerequisites

- `booleans`: not used, but it comes first, so that the start of the syllabus is a single line.
- `basics`: functions and `Integer` arithmetic.

## Notes for maintainers

- The exercise must not need any comparison or branching, since `conditionals` comes next, nor `let` or `where`, which come after that.
- Task 5 takes an `Integer`, unlike in `julia/currency-exchange`, so that it needs `mod`.
- The tests compare `Double` results with a tolerance of 1e-9.
- Amounts in the tests for tasks 4 and 6 stay away from whole multiples that depend on a rounding error.
