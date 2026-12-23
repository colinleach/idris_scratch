# Design

## Goal

Teach the `generics` concept: types with parameters, and functions that work for any type.

## Learning objectives

- Read a signature with type variables, and know which types have to be the same.
- Match on, and make, values of a type with a parameter.
- Write a function that changes the type parameter.
- Use two type variables at once.

## Out of scope

- Declaring a generic type: it is given, since the tests need it to compile.
  The introduction shows how it is done.
- Constraints such as `Show a =>`, which belong to the `interfaces` concept.
- `Type` and kinds, which only the concept's `about.md` covers.

## Concepts

- `generics`: type variables, and data types with parameters.

## Prerequisites

- `data-types`: constructors and patterns.
- `higher-order-functions`: a function as an argument, and `mapMaybe`.
- `tuples`: pairs of chests and treasures.

## Notes for maintainers

- The originals define the types themselves, and then only get the treasure.
  Tasks 2 to 5 are new here, and follow the OCaml track's version.
- The type `UnlockResult` of the originals is `Maybe` here.
