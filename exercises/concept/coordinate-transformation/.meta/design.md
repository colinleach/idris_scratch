# Design

## Goal

Teach the `currying` concept: functions that return functions, and calls with fewer arguments.

## Learning objectives

- Read a type such as `a -> (b -> c)`, and know that it is the same as `a -> b -> c`.
- Return a function, with an anonymous function or with one more parameter.
- Apply a function to only some of its arguments.
- Take functions as arguments, and return a new one that uses them.

## Out of scope

- `flip`, `curry` and `uncurry`, which no task needs.
- `.`, which belongs to the `function-composition` concept.
- Remembering earlier calls, as in the original: Idris has no variables that change here.

## Concepts

- `currying`: partial application, and functions that return functions.

## Prerequisites

- `higher-order-functions`: functions as arguments, and `map`.
- `tuples`: points.

## Notes for maintainers

- The tasks follow the OCaml track's version, where `keep_on_canvas` replaces the original's last task, which remembers earlier results.
- The types in the stub have parentheses around the last part, to show that the result is a function.
- The tests use some of the functions several times, to show that they are ready to use again.
