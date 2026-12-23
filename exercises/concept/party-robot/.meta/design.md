# Design

## Goal

Teach the `string-formatting` concept: building strings from other values.

## Learning objectives

- Turn a number into a string with `show`.
- Put strings and other expressions into a string with `\{ }`.
- Bring a string to a given length with `padLeft` and `padRight`.

## Out of scope

- `replicate`, which the introduction covers, but no task needs.
- Rounding a `Double` for display, `show` on strings, and the `Interpolation` interface, which only the concept's `about.md` covers.

## Concepts

- `string-formatting`: `show`, interpolation, `padLeft` and `padRight`.

## Prerequisites

- `strings`: joining strings, `\n`, and `Data.String`.

## Notes for maintainers

- The distance is a whole number of meters, unlike in `go/party-robot`, since rounding a `Double` for display takes several steps in Idris.
- Task 3 is not in `go/party-robot`: it needs `padRight`, and `padLeft` with spaces.
