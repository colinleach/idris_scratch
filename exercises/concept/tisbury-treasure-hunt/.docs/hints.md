# Hints

## General

- The Idris documentation has a section about [tuples][ref-docs-tuples].
- The [Tuples concept][concept-tuples] shows how to give names to the parts of a tuple.
- The type signatures show the shape of each tuple.

## 1. Extract a coordinate

- An entry in Azara's list has two parts, and you need the second.
- Use a pattern in place of the parameter, or a function for pairs.

## 2. Convert a coordinate

- `substr`, from the [Strings concept][concept-strings], takes a part of a string, and needs no import.
- A comma between the two parts, inside parentheses, makes a pair.

## 3. Compare two entries

- Bring both coordinates into the same format first, with the functions that you have already written.
- An entry in Rui's list has a tuple inside it, and one name in a pattern can stand for all of that tuple.
- `==` works on tuples as well.

## 4. Combine two entries

- You already have a function that tells whether the coordinates are the same.
- The coordinate in the result has Azara's format, so you do not need to build it from Rui's.
- If you need the parts of an entry as well as the whole, a function of its own can do the combining.

## 5. Follow a clue

- Match on the tuple, and use `_` for a part that can be anything.
- The equations are tried in order, so think about which one has to come first.

[concept-strings]: https://exercism.org/tracks/idris/concepts/strings
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[ref-docs-tuples]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#tuples
