# Design

## Goal

Teach the `folds` concept: turning a list into one value with `foldl`, rather than with recursion.

## Learning objectives

- Use `foldl`, with an operator, an anonymous function or a function of one's own.
- Choose the first value of the accumulator, and handle an empty list that has no answer.
- Keep two things in the accumulator, with a tuple.
- Build a list with a fold, and know its order.

## Out of scope

- `foldr`, `product` and `concat`, which the introduction covers, but no task needs.
- Folds over other types than lists.

## Concepts

- `folds`: `foldl` and the choice of an accumulator.

## Prerequisites

- `currying`: passing a function to a fold.
- `tuples`: an accumulator with two parts.
- `recursion` and `lists`: what a fold replaces.

## Notes for maintainers

- Tasks 2 and 5 come from `factor/librarians-ledger`, and the others follow the OCaml track's version.
- The tests cannot tell a fold from recursion.
- An account that overpays is limited in task 2 only, so tasks 4 and 5 stay simple.
