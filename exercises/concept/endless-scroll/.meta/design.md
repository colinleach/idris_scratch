# Design

## Goal

Teach the `laziness` concept: values that are worked out only when they are needed.

## Learning objectives

- Take a lazy argument, and use it only in the case that needs it.
- Read a type with a lazy field.
- Build a value that has no end.
- Combine two such values.

## Out of scope

- `Delay` and `Force`, which Idris inserts by itself.
- `Stream` and `Inf`, which belong to the `streams` concept.

## Concepts

- `laziness`: `Lazy` arguments and fields.

## Prerequisites

- `recursive-types`: the type for scrolls.
- `natural-numbers`: matching on a number of turns.
- `local-definitions`: a helper that remembers the pegs.

## Notes for maintainers

- `lean/endless-scroll` is part of a longer story, so this version has an opening of its own.
- One test passes a number that stops the program when it is worked out, with a message that says so.
- The stub does not mark the functions as `total`, since `pegged` and `turnsUntil` are not.
