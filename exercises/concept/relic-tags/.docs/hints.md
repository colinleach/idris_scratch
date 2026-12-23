# Hints

## General

- The library documentation describes the functions in [`Control.Monad.State`][ref-api-state].
- The [State concept][concept-state] shows how to read and change the state, and how to run a computation.

## 1. Stamp a tag

- Get the state first, and give it a name.
- The result is the number from before the stamp moved on.

## 2. Skip some tags

- One function changes the state with a function that you give it.

## 3. Label a find

- You already have a computation that stamps a tag, and `do` notation gives you its result.

## 4. Label all the finds

- One function carries out a computation for each element of a list, collects the results, and passes the state along.

## 5. Run a day

- Of the three functions that run a computation, one returns both the state and the result.
- The first argument is the state at the start.

## 6. Run a week

- A week is a list of days, and you already have a computation for a day.
- Nobody asks for the last state this time.

[concept-state]: https://exercism.org/tracks/idris/concepts/state
[ref-api-state]: https://idris-lang.github.io/Idris2/base/docs/Control.Monad.State.html
