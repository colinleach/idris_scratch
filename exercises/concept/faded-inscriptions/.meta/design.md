# Design

## Goal

Teach the `functors` concept: changing the values inside a structure, and nothing else.

## Learning objectives

- Implement `Functor` for a record and for a type with several constructors.
- Write a function that works for any functor.
- Use `map` with a function that changes the type of the values.
- Reach the values in a functor inside another functor.

## Out of scope

- `Applicative` and `Monad`, which have concepts of their own.
- `Bifunctor`, and operators such as `$>`, which only the concept's `about.md` covers.

## Concepts

- `functors`: `map` and the interface `Functor`.

## Prerequisites

- `interfaces`: implementations and constraints.
- `either`: not used, but it is one of the functors in the introduction.
- `chars`: the capital letter in task 3.

## Notes for maintainers

- `lean/faded-inscriptions` is part of a longer story, so this version has an opening of its own.
- Idris has no function that makes the first letter of a string a capital, so task 3 takes one step more than in the original.
