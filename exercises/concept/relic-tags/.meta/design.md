# Design

## Goal

Teach the `state` concept: calculations that pass a changing value along, without references.

## Learning objectives

- Read and change the state with `get`, `put` and `modify`.
- Combine computations with `do` notation and with `traverse`.
- Run a computation from an ordinary function, and choose which results to keep.

## Out of scope

- Combining `State` with other monads, which belongs to the `monad-transformers` concept.
- How `State` is defined.

## Concepts

- `state`: `State` and its functions.

## Prerequisites

- `monads`: `do` notation.
- `applicatives`: `traverse`.

## Notes for maintainers

- `lean/relic-tags` is part of a longer story, so this version has an opening of its own.
- Tasks 2, 3 and 6 are new: they need `modify`, split labelling into two steps, and need `evalState`.
  The original's task that stamps a number of tags is left out.
- `runState` in Idris returns the state first, unlike in Lean and Haskell, so `runDay` does the same.
