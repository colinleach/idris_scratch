# Design

## Goal

Teach the `ordering` concept: comparing values, and sorting by any order.

## Learning objectives

- Implement `Ord` for a type of one's own, and know that `<` and `max` come with it.
- Write a function that returns an `Ordering`, and match on one.
- Sort by one part of a value.
- Combine two or more orderings, and reverse one.

## Out of scope

- Implementing `Eq`, which belongs to the `interfaces` concept: it is given.
- An `Ord` for cards, since there is more than one useful order for them.

## Concepts

- `ordering`: `Ordering`, `compare`, `Ord` and sorting.

## Prerequisites

- `interfaces`: implementing `Ord`.
- `records`: the type for cards.

## Notes for maintainers

- Task 1 is not in `elm/blorkemon-cards`: Elm has no way to give a type an order of its own.
  The condition is a field of a card here, and is part of task 4.
  Task 2 replaces the original's `isMorePowerful`, and `maxPower` is left out.
- The tests compare only the names on sorted cards, so that students need no `Eq` or `Show` for `Card`.
