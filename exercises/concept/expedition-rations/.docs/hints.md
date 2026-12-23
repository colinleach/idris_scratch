# Hints

## General

- The Idris documentation has sections about [`let`][ref-docs-let] and [`where`][ref-docs-where].
- The [Local Definitions concept][concept-local-definitions] shows how to indent each of them.
- A function that you wrote for an earlier task can be called in a later one.

## 1. Buy enough crates

- First find how many rations the whole group needs.
- `div`, from the [Numbers concept][concept-numbers], rounds down, but here a part of a crate counts as a whole one.
  Think about what you could add to the number of rations before you divide.

## 2. Count the spare rations

- Two numbers are easy to work out: the rations in the crates, and the rations that the travelers need.
- Both can be defined in the same `let`, each on a line of its own.

## 3. Calculate the cost

- The number of crates is needed twice: to choose the price of a crate, and to work out the total.
  Give it a name, so that you write the call only once.
- The price of a crate can be a definition in a `where`, with a type signature of its own.

## 4. Share the cost

- This rounds up too, as in task 1, but the number to divide by is a different one.
- If you notice that you write the same calculation twice, you can make it a function of its own, above both of them.

[concept-local-definitions]: https://exercism.org/tracks/idris/concepts/local-definitions
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[ref-docs-let]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#let-bindings
[ref-docs-where]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#where-clauses
