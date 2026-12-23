# Hints

## General

- The library documentation describes [`Num` and `Neg`][ref-api-num].
- The [Operators concept][concept-operators] shows how to implement them, and how to define new operators.
- The lines that start with `export infix` are already complete.
  Without them, Idris could not read an expression with the operator.

## 1. Write a vector as a literal

- The result is a new vector, made with the constructor.

## 2. Add two vectors

- The definition of `*` in the stub shows how to get at the coordinates of both vectors.

## 3. Turn around and subtract

- The coordinates are integers, so `negate` and `-` already work on them.

## 4. Repeat a stride

- Repeating a stride multiplies both of its coordinates by the same number.

## 5. Plot a course

- With no strides, there is still one position in the list.
- Otherwise, the course goes on from the next position, with the rest of the strides.
- The [Recursion concept][concept-recursion] shows functions that go through a list.

## 6. Measure a distance

- Look at one coordinate at a time.
- `abs` returns a number without its sign.

[concept-operators]: https://exercism.org/tracks/idris/concepts/operators
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[ref-api-num]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Num.html
