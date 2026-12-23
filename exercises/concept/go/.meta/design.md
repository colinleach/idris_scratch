# Design

## Goal

Teach the `monads` concept: steps that depend on earlier ones, any of which can fail.

## Learning objectives

- Connect two steps with `>>=`.
- Write several steps in `do` notation, with `<-` and `let`.
- Stop on a condition with `when`.
- Connect any number of steps with recursion.

## Out of scope

- Implementing `Monad`.
- Monads other than `Either`, which have concepts of their own, or are covered only in the introduction, as `Maybe` is.
- Matching in a bind with `|`.

## Concepts

- `monads`: `>>=` and `do` notation.

## Prerequisites

- `applicatives`: `pure`.
- `either`: the result of a rule.
- `records`: the game.
- `recursion`: the list of turns in task 5.

## Notes for maintainers

- The originals have one task, which is tasks 3 and 4 here.
  The others are new, so that `>>=`, `when` and `do` are met one at a time.
- The tests cannot tell `>>=` from matching on `Left` and `Right`.
