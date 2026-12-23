# Design

## Goal

Teach the `tuples` concept: keeping several values together, and taking them apart again.

## Learning objectives

- Read the type of a tuple, including one inside another.
- Take a tuple apart with a pattern in place of a parameter.
- Return several values as a tuple.
- Compare tuples with `==`.
- Match on the values inside a tuple, using `_` for the ones that do not matter.

## Out of scope

- `case` on two values at once, which the introduction covers, but no task needs.
- `()`, and longer tuples being nested pairs, which only the concept's `about.md` covers.
- Reading a number from a string, which belongs to the `maybe` concept.

## Concepts

- `tuples`: tuples, their types and their patterns.

## Prerequisites

- `pattern-matching`: patterns in place of parameters, and the order of the equations.
- `strings`: `substr`.

## Notes for maintainers

- Both parts of Rui's coordinates are strings, so that nobody needs `chars` or a conversion that can fail.
- Task 5 is not in `fsharp/tisbury-treasure-hunt`: it needs patterns with values in them.
