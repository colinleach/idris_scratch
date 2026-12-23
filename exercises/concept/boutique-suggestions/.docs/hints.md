# Hints

## General

- The Idris documentation has a section about [list comprehensions][ref-docs-comprehensions].
- The [List Comprehensions concept][concept-list-comprehensions] shows ranges, generators and conditions.
- A long comprehension can run over several lines.

## 1. List the sizes

- A range has two dots between its last two values.
- The second value of a range sets the step, and it can be calculated from the first.

## 2. Suggest every outfit

- You need one generator for the tops, and one for the bottoms.
- The last generator changes fastest, so think about which one comes first.
- The [String Formatting concept][concept-string-formatting] shows how to put names into a string.

## 3. Leave out the outfits that clash

- A generator can have a pattern on its left, which gives names to both parts of a pair.
- A condition after the generators decides which outfits are kept.

## 4. Suggest what a customer can afford

- The price of the outfit is needed twice: in the condition, and in the description.
  A `let` in the comprehension can give it a name.
- The price is a number, so it needs `show`.

[concept-list-comprehensions]: https://exercism.org/tracks/idris/concepts/list-comprehensions
[concept-string-formatting]: https://exercism.org/tracks/idris/concepts/string-formatting
[ref-docs-comprehensions]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#list-comprehensions
