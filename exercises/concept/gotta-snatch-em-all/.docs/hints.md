# Hints

## General

- The library documentation describes all the functions in [`Data.SortedSet`][ref-api-sortedset].
- The [Sets concept][concept-sets] shows the most important ones.
- If Idris complains about an ambiguous `toList`, write `Prelude.toList`.

## 1. Start a collection

- A set can be made from a list, and drops the duplicates.

## 2. Grow the collection

- Look for the card in the collection as it was before.
- Adding a card that is there already does no harm.

## 3. Start trading

- There are two conditions, and both have to be true.
- The new collection needs two changes, one after the other.

## 4. Count the cards that they do not have

- One of the operations that combine two sets gives exactly these cards.
- The length of a list is easy to find, so make a list from the set.

## 5. Find the cards that everybody has

- Another operation gives the cards that are in both of two sets.
- For any number of friends, use it in a fold, as in the [Folds concept][concept-folds].
  Your own collection is a good start.

## 6. Count all the cards

- This is a fold with one more operation, and there is a set to start with that has nothing in it.

## 7. Split off the shiny cards

- The list of a set's values is already in alphabetical order, and `filter` keeps the order.
- `isPrefixOf` from `Data.String`, which the stub imports, tells whether a string starts with another one.

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-sets]: https://exercism.org/tracks/idris/concepts/sets
[ref-api-sortedset]: https://idris-lang.github.io/Idris2/base/docs/Data.SortedSet.html
