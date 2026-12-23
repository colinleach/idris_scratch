# Hints

## General

- The Idris documentation has a section about [`Maybe`][ref-docs-maybe].
- The stub already imports the modules [`Data.Maybe`][ref-api-data-maybe] and [`Data.String`][ref-api-data-string].
- The [Maybe concept][concept-maybe] shows how to match on one `Maybe`, and on two.
- If the message is `Mismatch between: Maybe Double and Double.`, or the reverse, look for a missing `Just`, or a value that is still inside one.

## 1. Show a whole number

- Write one equation for each constructor of `Maybe`.
- The size inside the `Just` is a plain `Double`, which can be converted as in the [Numbers concept][concept-numbers].
- The result is a `Maybe` too.

## 2. Calculate the size of a slice

- A function of its own for the area, from a plain `Double` and a plain `Integer`, keeps the arithmetic apart from the missing values.
- Only one equation needs both values, and another can deal with everything else.
- When both values are there, you still have to check them before you calculate.

## 3. Read what a visitor typed

- The module `Data.String` has one function that reads a `Double`, and one that reads an `Integer`.
- Their results are just what your function from task 2 takes.

## 4. Find the bigger slice

- You can match on both values, or give a missing size a default.
- Think about which default would be smaller than every real size.

[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[ref-api-data-maybe]: https://idris-lang.github.io/Idris2/base/docs/Data.Maybe.html
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[ref-docs-maybe]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#maybe
