# Hints

## General

- The [Generics concept][concept-generics] shows functions on a type that has a parameter.
- The Idris documentation has a section about [data types][ref-docs-data] with parameters, such as `List`.
- Nothing is known about a value of type `a`, so you cannot compare or change it, but the password is always a `String`.

## 1. Get the treasure

- A pattern with the constructor gives names to the password and the treasure.
- The result is a `Maybe`, so the treasure needs a `Just`.

## 2. Change the treasure

- The spell is a function, so apply it to the treasure.
- The result is a new chest, made with the constructor.

## 3. Swap two treasures

- A pattern can take apart the pair and both chests at once, as the [Tuples concept][concept-tuples] shows.
- The type of the result tells you where each treasure has to go.

## 4. Combine two chests

- Compare the two passwords first.
- The treasure of the new chest is a pair.

## 5. Open many chests

- The function from task 1 opens one chest, and returns a `Maybe`.
- One of the functions in the [Higher-Order Functions concept][concept-higher-order-functions] applies such a function to a list, and leaves out each `Nothing`.
  The stub already imports `Data.List`.

[concept-generics]: https://exercism.org/tracks/idris/concepts/generics
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[ref-docs-data]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#data-types
