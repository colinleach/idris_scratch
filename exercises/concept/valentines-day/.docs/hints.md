# Hints

## General

- The Idris documentation has a section about [data types][ref-docs-data].
- The [Data Types concept][concept-data-types] shows how to match on a constructor, and use what it holds.
- If the message is that a function `is not covering`, it also names a constructor that has no equation.

## 1. Answer your partner

- Each constructor needs an equation of its own, with a string as the result.

## 2. Rate an activity

- The result is a constructor, not a string.
- The pattern for a movie or a restaurant can say which genre or cuisine it means.
- For a walk, give the distance a name, and compare it on the right-hand side, as in the [Conditionals concept][concept-conditionals].

## 3. Describe an activity

- Idris cannot turn a constructor of a new type into a string by itself.
- A function of its own that gives the name of a genre keeps the main one short, and the same goes for a cuisine.
- The distance is a number, so it needs `show`, from the [String Formatting concept][concept-string-formatting].

## 4. Suggest something else

- The result is an activity, so some of the results need an argument.
- Where the argument of a constructor does not matter, the pattern can skip it with `_`.
- An argument that is more than a name or a number needs parentheses.

[concept-conditionals]: https://exercism.org/tracks/idris/concepts/conditionals
[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-string-formatting]: https://exercism.org/tracks/idris/concepts/string-formatting
[ref-docs-data]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#data-types
