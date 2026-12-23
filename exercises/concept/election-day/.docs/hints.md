# Hints

## General

- The library documentation describes the functions in [`Data.IORef`][ref-api-ioref].
- The [Mutable References concept][concept-mutable-references] shows how to make, read and change a reference.
- A counter is not a number: you have to read it before you can calculate with its votes.

## 1. Create a vote counter

- One function makes a new reference with a given content.

## 2. Add some votes

- One function changes the content of a reference with a function that you give it.

## 3. Count the ballots

- You already have a function that adds votes.
- The [IO concept][concept-io] shows how to carry out an action for each element of a list.
- `when` from the [Monads concept][concept-monads] carries out an action only if a condition is true.

## 4. Announce a result

- Read the counter first, and then build the string.
- The result is an `IO String`, so the string has to be put into an action.

## 5. Correct a mistake

- `-` does not work on a `Nat`, but `minus` does.
- If you read both counters before you change either, the second change may undo the first.
  Think of what happens when both are the same counter.

[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[concept-mutable-references]: https://exercism.org/tracks/idris/concepts/mutable-references
[ref-api-ioref]: https://idris-lang.github.io/Idris2/base/docs/Data.IORef.html
