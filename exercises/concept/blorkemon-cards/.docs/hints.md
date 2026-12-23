# Hints

## General

- The library documentation describes [`Ord` and `compare`][ref-api-eqord], and the functions for [sorting a list][ref-api-data-list].
- The [Ordering concept][concept-ordering] shows how to compare, combine and reverse.

## 1. Compare the condition of two cards

- There are nine pairs of conditions, but you do not need nine equations.
- A function that gives each condition a number makes the comparison easy.
  Define it above the implementation that uses it.

## 2. Compare the power of two cards

- The power is a number, and numbers can already be compared.

## 3. Sort the cards by monster

- `sortBy` needs a comparison function.
- `comparing` makes one from a function that finds the part to compare.

## 4. Put the coolest cards first

- `Bool` has an order as well: `False` comes before `True`.
- Your implementation from task 1 compares the conditions.
- An operator combines two orderings, and only looks at the second if the first is `EQ`.
  It can be used again, for a third one.
- Sorting goes from the smallest to the largest, so the comparison has to be reversed.

## 5. Compare the shiny power

- This combines two of the comparisons from task 4, but the other one is more important.

## 6. Predict the winner

- An `Ordering` has three constructors, so match on the result of task 5.

[concept-ordering]: https://exercism.org/tracks/idris/concepts/ordering
[ref-api-data-list]: https://idris-lang.github.io/Idris2/base/docs/Data.List.html
[ref-api-eqord]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.EqOrd.html
