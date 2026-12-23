# Design

## Goal

Teach the `recursion` concept: going through a list with a function that calls itself.

## Learning objectives

- Write a base case and a recursive case for a function on a list.
- Combine the first element with the result for the rest.
- Build a new list with recursion.
- Stop before the end of the list, when the answer is known.
- Recognize when recursion is not needed.

## Out of scope

- Accumulators, which the introduction covers, but no task needs.
- Tail calls and `mutual` recursion, which only the concept's `about.md` covers.
- `map`, `filter` and `any`, which belong to the `higher-order-functions` concept, and `foldr`, which belongs to `folds`.

## Concepts

- `recursion`: recursive functions on lists.

## Prerequisites

- `lists`: matching on `[]` and `::`.
- `maybe`: the result of task 1.

## Notes for maintainers

- Task 6 is not in `elixir/bird-count`: it builds a new list.
- The usual name `total` for task 4 is a keyword in Idris, so the function is `totalBirds`.
- The tests cannot tell recursion from library functions, such as `sum`.
