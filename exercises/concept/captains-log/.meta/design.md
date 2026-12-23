# Design

## Goal

Teach the `randomness` concept: random values as the results of actions.

## Learning objectives

- Choose from a list with `rndSelect`.
- Get a random number in a range, of both types.
- Calculate with random results, and combine several of them.
- Choose from a list that is not known when the program is compiled.

## Out of scope

- `randomIO` and pure generators, which only the concept's `about.md` covers.
- Shuffling a list.

## Concepts

- `randomness`: `randomRIO` and `rndSelect`.

## Prerequisites

- `io`: actions, `<-` and `pure`.
- `chars`: the planetary classes.
- `lists` and `maybe`: the starships in task 6.

## Notes for maintainers

- The tests repeat each action many times, and check the range and the variety of the results.
  The numbers of calls make a wrong failure practically impossible: the least certain ones, for early and late stardates, each fail about once in 10^13 runs.
- Tasks 1 to 4 follow `julia/captains-log`.
  Task 5 is new, and task 6 is simpler than the original, which picks several starships without repeating one.
- The examples with random results are marked `text`, since they cannot be checked.
