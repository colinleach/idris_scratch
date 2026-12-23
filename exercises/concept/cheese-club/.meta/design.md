# Design

## Goal

Teach the `higher-order-functions` concept: passing functions to the library's functions for lists.

## Learning objectives

- Pass a named function to another function.
- Write an anonymous function, and an operator section.
- Choose between `map`, `filter`, `mapMaybe`, `find`, `any` and `all`.
- Use a name from outside in an anonymous function.
- Work on a list of lists.

## Out of scope

- Writing a function that takes a function, which the introduction shows, and which the exercise of `currying` practises.
- Folds, which have a concept of their own.

## Concepts

- `higher-order-functions`: functions as arguments, anonymous functions, and the common functions for lists.

## Prerequisites

- `recursion` and `lists`: what these functions replace.
- `maybe`: the results of `parseInteger` and `find`.

## Notes for maintainers

- Tasks 1, 6 and 7 are not in `julia/cheese-club`: they need `mapMaybe`, `any` with `find`, and a function that uses a name from outside.
- The tests cannot tell these functions from recursion.
