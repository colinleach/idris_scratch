# Hints

## General

- The [Lists concept][concept-lists] shows how to build a list, and how to take one apart.
- The stub already imports the module [`Data.List`][ref-api-data-list].

## 1. Create a new list

- An empty list is written with the same brackets as any other list, with nothing between them.

## 2. Define an existing list

- The languages are strings, separated by commas.

## 3. Add a new language to a list

- One operator puts a single element in front of a list, and another joins two lists.

## 4. Count the languages on a list

- The function that does this for a string has the same name for a list.

## 5. Reverse a list

- There is a function for this, which needs no import.

## 6. Find the next language to learn

- A function in `Data.List` returns the first element in a `Maybe`.
- You can also match on the empty list, and on a list with a first element, as in the [Maybe concept][concept-maybe].

## 7. Check if a list is exciting

- A pattern for a list can contain strings, which match only themselves.
- `[a, b]` as a pattern matches only a list of two elements, while a pattern with `::` can match a longer one.
- The last equation deals with every other list.

[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[ref-api-data-list]: https://idris-lang.github.io/Idris2/base/docs/Data.List.html
