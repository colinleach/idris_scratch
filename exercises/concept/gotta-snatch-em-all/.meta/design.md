# Design

## Goal

Teach the `sets` concept: collections without duplicates, with `Data.SortedSet`.

## Learning objectives

- Make a set from a list, and a list from a set.
- Add, remove and look for a value.
- Use `union`, `intersection` and `difference`, also on a whole list of sets.

## Out of scope

- Values of a type of one's own, which need `Ord` from the `ordering` concept.
- How a set is stored.

## Concepts

- `sets`: `SortedSet` and its functions.

## Prerequisites

- `maps`: the same style of functions, on keys with values.
- `folds`: combining a list of sets.
- `tuples` and `maybe`: the results of tasks 2, 3 and 7.

## Notes for maintainers

- The exercise follows the OCaml track's version, which differs from `gleam/gotta-snatch-em-all`: a trade returns a `Maybe`, task 4 is new, and the last task returns both groups.
- The argument for the collection is the last one in tasks 2 and 3, as in `Data.SortedSet`.
- `map` on a `Maybe` belongs to the `functors` concept, so the instructions of task 3 have no code example.
