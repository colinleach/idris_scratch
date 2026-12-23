# Hints

## General

- The Idris documentation has a short example of [`if`][ref-docs-if].
- The [Conditionals concept][concept-conditionals] shows how to choose between more than two results.
- A function that you wrote for an earlier task can be called in a later one.

## 1. Calculate the success rate

- The conditions are tried in order, so each one only has to rule out what is left after those before it.
- The last result needs no condition of its own, only an `else`.

## 2. Calculate the production rate per hour

- Find how many cars are produced in all, then what fraction of them work.
- The speed is an `Integer` and the success rate is a `Double`.
  The [Numbers concept][concept-numbers] shows how to convert one to the other.

## 3. Calculate the number of working items per minute

- There are 60 minutes in an hour, and you already know the rate per hour.
- Converting a `Double` to an `Integer` cuts off the unfinished car.
- `cast` takes one argument, so a calculation that you want to convert needs parentheses around it.
  Without them, only its first part is converted.

[concept-conditionals]: https://exercism.org/tracks/idris/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[ref-docs-if]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#primitive-types
