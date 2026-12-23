# Design

## Goal

Teach the `data-types` concept: types whose values are a list of constructors, with or without arguments.

## Learning objectives

- Read a `data` declaration.
- Match on constructors, and name their arguments.
- Match on a constructor inside another.
- Return a constructor, with and without arguments.
- Cover every constructor, with the compiler's help.

## Out of scope

- Declaring a type: the types are given, since the tests need them to compile.
  The introduction shows how it is done.
- Recursive types and type parameters, which have concepts of their own.
- `==` and `show` for a new type, which need the `interfaces` concept.

## Concepts

- `data-types`: `data` declarations, constructors, and matching on them.

## Prerequisites

- `pattern-matching`: several equations, and `_`.
- `string-formatting`: `show` and interpolation.
- `conditionals`: the distance of a walk.

## Notes for maintainers

- Four of the five tasks of `fsharp/valentines-day` define types.
  Only rating the activity is left of them, and tasks 1, 3 and 4 are new.
- `Yes`, `No` and `Maybe` in the original are `Good`, `Bad` and `Unsure` here: Idris's prelude already has constructors named `Yes` and `No`, and a type named `Maybe`.
- The tests compare names of the constructors, so that students need no `Eq` or `Show`, and may still add them.
