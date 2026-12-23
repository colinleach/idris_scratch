# Design

## Goal

Teach the `recursive-types` concept: types that contain themselves, and the functions that follow their form.

## Learning objectives

- Read a type that refers to itself.
- Write a function with one equation for each constructor, and a recursive call where the type contains itself.
- Return a value of a recursive type.

## Out of scope

- Types with two recursive arguments, such as trees, which the introduction covers, but no task needs.
- Types with parameters, which belong to the `generics` concept.

## Concepts

- `recursive-types`: types that refer to themselves, and recursion on them.

## Prerequisites

- `data-types`: constructors and patterns.
- `recursion`: recursive functions, also for the list of pizzas.

## Notes for maintainers

- Tasks 3 and 4 are not in `fsharp/pizza-pricing`: they ignore one extra, and return a value of the recursive type.
- `folds` is not a prerequisite, so the prices of an order are added up with recursion.
