# Hints

## General

- The library documentation describes the functions in [`Data.Fin`][ref-api-fin] and [`Data.Vect`][ref-api-vect].
- The [Fin concept][concept-fin] shows how to use a `Fin` as a position in a vector.

## 1. Name a lantern

- The names can be a vector of their own, and then the lantern is a position in it.
- One equation for each lantern works, too.

## 2. Walk to the next lantern

- There is a function that goes round, like the hours on a clock.

## 3. Leave an offering

- One function changes the element at a position with a function that you give it.

## 4. Correct a mistake

- Both lists have to be read from the ring as it was at the start.
- Replacing one element gives a new ring, in which you can replace another one.

## 5. Read a lantern number

- A conversion that can fail gives a `Maybe`, and needs to know how many lanterns there are.

## 6. Look up the offerings

- Use your function from task 5, and match on its result, as in the [Maybe concept][concept-maybe].

[concept-fin]: https://exercism.org/tracks/idris/concepts/fin
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[ref-api-fin]: https://idris-lang.github.io/Idris2/base/docs/Data.Fin.html
[ref-api-vect]: https://idris-lang.github.io/Idris2/base/docs/Data.Vect.html
