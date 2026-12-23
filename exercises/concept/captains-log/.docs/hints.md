# Hints

## General

- The library documentation describes the functions in [`System.Random`][ref-api-random].
- The [Randomness concept][concept-randomness] shows how to get a random number, and how to choose from a list.
- Everything random is an action, so its result needs a `<-` in a `do` block, as in the [IO concept][concept-io].

## 1. Generate a random planet

- One function chooses from a list that is written out.
- A `Char` is written between single quotes.

## 2. Generate a random registry number

- Where nothing says which type of number is wanted, you have to write it.
- The number has to become a part of a string.

## 3. Generate a random stardate

- The type of `randomStardate` already says that the numbers are of type `Double`.

## 4. Generate a rounded stardate

- Rounding is not needed.
- Think of the stardate in tenths, which is a whole number.
- An `Int32` has to be converted before a division with `/`.

## 5. Write a log entry

- Carry out three of your actions, and give each result a name.
- `pack` turns a list of characters into a string.
- `show` on a `Double` writes one decimal place if there is only one.

## 6. Pick a starship

- Deal with the empty list first.
- There are two ways to deal with any other list.
- The first is to match on it with `::`.
  `rndSelect` accepts a list that is written with `::`, since it cannot be empty.
  Its result still has to be put into a `Just`.
- The second is to choose a random position.
  The first position is 0, so think about the last one.
  The type of the number has to be written here, as in task 2.
- `drop` leaves out the elements before a position, and the [Lists concept][concept-lists] shows how to get the first element of what is left.
- `cast` converts between `Nat` and `Int32`, in both directions.

[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-randomness]: https://exercism.org/tracks/idris/concepts/randomness
[ref-api-random]: https://idris-lang.github.io/Idris2/contrib/docs/System.Random.html
