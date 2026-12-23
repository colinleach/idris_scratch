# Hints

## General

- The [Monoids concept][concept-monoids] shows both implementations for a type, and how to combine a whole list.
- The library documentation describes [`concat` and `concatMap`][ref-api-foldable], next to the folds.

## 1. Combine two tallies

- Each field of the result needs the same field of both tallies.
- Give the names in two patterns different endings, since a name can appear only once.

## 2. Count the whole harvest

- Think about which number changes nothing when you add it.
- After that, a ready-made function does all the work.

## 3. Compare two pumpkins

- Start with the cases in which one of the two is `Nobody`.
- Only the case with two growers needs a comparison.
- Take care with two pumpkins of the same weight.

## 4. Find the champion

- The instructions of task 3 already say which champion changes nothing.
- Each pair in the list has to become a `Champion` before it can be combined.
  One function does both.

## 5. Combine the tables

- The constraint `Monoid a` is all that you know about the type, and all that you need.
- The results of one table are a list that you can combine, and so are the results of all the tables.

[concept-monoids]: https://exercism.org/tracks/idris/concepts/monoids
[ref-api-foldable]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Interfaces.html#Prelude.Interfaces.Foldable
