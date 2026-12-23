# Hints

## General

- The Idris documentation has a section about [anonymous functions and operator sections][ref-docs-lambda].
- The [Higher-Order Functions concept][concept-higher-order-functions] shows what `map`, `filter` and the others do.
- The stub already imports the modules [`Data.List`][ref-api-data-list] and [`Data.String`][ref-api-data-string].
- An anonymous function needs parentheses around it when it is an argument.

## 1. Read the ratings

- A function in `Data.String` turns a string into a `Maybe`, as the [Maybe concept][concept-maybe] shows.
- One of the functions for lists keeps what is in each `Just`, and leaves out each `Nothing`.

## 2. Recognize an emphatic customer

- Something has to be true for every element of the list.

## 3. Pick out the emphatic customers

- You want to keep some elements, and leave out the others.
- Each element is itself a list, and you already have a function that takes such a list.

## 4. Change ratings to binary

- The result has one element for each element of the list.

## 5. Make a matrix

- The function that you need for each row exists already.

## 6. Find a customer who is hard to please

- You need only the first row that fits, and there may be none.
- Whether a row has a 1 in it is a question about at least one of its elements.

## 7. Find the cheese lovers

- To count the 1s in a row, keep only those, and find the length of what is left.
- The function for one row can use the number, although it is not one of its own parameters.

[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[ref-api-data-list]: https://idris-lang.github.io/Idris2/base/docs/Data.List.html
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[ref-docs-lambda]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#aside-anonymous-functions-and-operator-sections
