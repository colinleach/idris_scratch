# Hints

## General

- The library documentation describes the interface [`Functor`][ref-api-functor].
- The [Functors concept][concept-functors] shows how to implement it for a type with a parameter.

## 1. Map over a shelf

- The items are a list, and lists already have `map`.
- The result is a new shelf with the same label.

## 2. Map over a reading

- Write one equation for each constructor.
- The doubt is always a `String`, so the function cannot be applied to it.

## 3. Make a fair copy

- First write a function that makes the fair copy of one string.
  The [Chars concept][concept-chars] shows how to get at the characters.
- The constraint `Functor f` gives you only one way to reach the texts.

## 4. Mark the items

- Your `map` from task 1 works for any function, also for one that makes a pair.
- An anonymous function can use the shelf's label.

## 5. Count the runes

- There are two functors here, one inside the other, and each needs a `map` of its own.

[concept-chars]: https://exercism.org/tracks/idris/concepts/chars
[concept-functors]: https://exercism.org/tracks/idris/concepts/functors
[ref-api-functor]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Interfaces.html#Prelude.Interfaces.Functor
