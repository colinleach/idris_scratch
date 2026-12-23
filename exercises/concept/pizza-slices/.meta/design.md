# Design

## Goal

Teach the `maybe` concept: values that may be missing.

## Learning objectives

- Read a type such as `Maybe Double`.
- Match on `Just` and `Nothing`, for one value and for two.
- Return `Just` a result, or `Nothing` when there is none.
- Replace a missing value with a default.
- Read numbers from strings with `parseDouble` and `parseInteger`.

## Out of scope

- `map`, `<*>` and `>>=` on `Maybe`, which have concepts of their own.
- `maybe`, `isJust` and `<|>`, which only the concept's `about.md` covers.
- Errors that say what went wrong, which belong to the `either` concept.

## Concepts

- `maybe`: `Maybe`, matching on it, `fromMaybe`, and functions that may have no answer.

## Prerequisites

- `data-types`: matching on constructors with arguments.
- `local-definitions`, `conditionals` and `numbers`: the area of a slice, and the limits of the arguments.

## Notes for maintainers

- Task 1 is not in `swift/pizza-slices`: it is a first match on a `Maybe`, with nothing else to think about.
- The tests compare `Double` results with a tolerance of 1e-9.
