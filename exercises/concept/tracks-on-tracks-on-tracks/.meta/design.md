# Design

## Goal

Teach the `lists` concept: building lists, using the common functions, and matching on them.

## Learning objectives

- Write a list, including the empty one, and read a type such as `List String`.
- Add an element with `::`.
- Use `length`, `reverse` and `head'`.
- Match on lists of a given length, and on a list with a first element.

## Out of scope

- Recursive functions on lists, which belong to the `recursion` concept.
- `map` and `filter`, which belong to the `higher-order-functions` concept.
- `++` and `elem`, which the introduction covers, but no task needs.

## Concepts

- `lists`: `List`, `[]`, `::`, common functions, and patterns.

## Prerequisites

- `maybe`: the result of `head'`.
- `pattern-matching` and `strings`: strings as patterns.

## Notes for maintainers

- Task 6 is not in `fsharp/tracks-on-tracks-on-tracks`: it needs a list that may be empty.
- The favorite language is Idris rather than F#.
