# Design

## Goal

Teach the `maps` concept: storing values under keys with `Data.SortedMap`.

## Learning objectives

- Make a map from a list, or start with an empty one.
- Insert, delete, change and look up an entry.
- Handle a key that is not in the map.
- Change every value.
- Build a map with a fold.

## Out of scope

- `insertWith` and `mergeWith`, which only the concept's `about.md` covers.
- Keys of a type of one's own, which need `Ord` from the `ordering` concept.

## Concepts

- `maps`: `SortedMap` and its functions.

## Prerequisites

- `folds`: building a map from a list.
- `maybe`: the result of looking up a key.
- `tuples`: the entries of a map.

## Notes for maintainers

- Tasks 6 and 7 are not in `gleam/high-score-board`: they need `lookup` and a fold.
- The board is the last argument, as in `Data.SortedMap`, and not the first, as in the original.
