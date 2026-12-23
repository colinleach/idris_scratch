# Design

## Goal

Teach the `applicatives` concept: calling a function on arguments that each may fail, and collecting every error.

## Learning objectives

- Use `<$>` and `<*>` with an operator and with a constructor.
- Implement `Applicative` for a type that holds errors.
- Use `traverse` with an applicative of one's own.

## Out of scope

- `Functor` for `Checked`: it is given, since the `functors` concept covers it.
- Idiom brackets and `Alternative`, which only the concept's `about.md` covers.

## Concepts

- `applicatives`: `pure`, `<*>` and `traverse`.

## Prerequisites

- `functors`: `<$>`, and the implementation that `Applicative` builds on.
- `monoids`: not used, but collecting errors combines lists.
- `tuples`: the entries in task 4.

## Notes for maintainers

- `lean/hoist-manifest` is part of a longer story, so this version has an opening of its own, and weighs in kilograms.
- The original forbids `match` in task 1; here, the tests cannot tell, and the instructions do not say.
- `Checked` cannot be a monad that agrees with this `<*>`, which matters for the next concept, but is not mentioned.
