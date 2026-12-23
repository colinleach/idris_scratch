# Design

## Goal

Teach the `either` concept: results that say what went wrong.

## Learning objectives

- Return `Right` with a result, or `Left` with an error.
- Use a type of one's own for the errors.
- Match on an `Either`, and pass on an error unchanged.
- Change only the result, or only the error.

## Out of scope

- `map`, `<*>` and `>>=` on `Either`, which belong to the `functors`, `applicatives` and `monads` concepts.
- The functions in `Data.Either`, which only the concept's `about.md` covers.
- Collecting several errors.

## Concepts

- `either`: `Either`, `Left` and `Right`.

## Prerequisites

- `chars`: questions about the characters of a password.
- `data-types`: the type for the broken rules.

## Notes for maintainers

- The rules follow `fsharp/password-checker`, and the tasks follow the OCaml track's version.
- The tests compare the names of the rules, so that students need no `Eq` or `Show`.
