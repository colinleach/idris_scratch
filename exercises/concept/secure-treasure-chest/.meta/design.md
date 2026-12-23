# Design

## Goal

Teach the `modules` concept: deciding what other modules can see, and hiding the constructor of a type.

## Learning objectives

- Choose between no modifier, `export` and `public export`, for types and for functions.
- Make an abstract type, whose values can only be made and opened by one's own functions.
- Know that a module can use its own private definitions.

## Out of scope

- `import ... as` and `namespace`, which the introduction covers, but no task needs.
- Writing several files, since a solution is one file.

## Concepts

- `modules`: visibility and abstract types.

## Prerequisites

- `generics`: the type for chests.
- `maybe`: the results of all functions.

## Notes for maintainers

- The modifiers are the point of the exercise, so the stub has wrong ones, and the tests do not compile before task 1 is solved.
  This is the only exercise whose stub gives the status `error`.
- The tests use `failing` blocks to check what is hidden, and `Refl` to check that the definition of `minimumLength` can be seen.
  They check that the definition of `createChest` is hidden, but not those of the other three functions, as the instructions say.
- Tasks 4 and 5 are not in `gleam/secure-treasure-chest`, and follow the OCaml track's version.
- The original returns messages; here, the results are `Maybe` values, since `either` is not a prerequisite.
