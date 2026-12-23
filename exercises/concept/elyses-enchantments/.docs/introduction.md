# Introduction

## Vectors

A `List Integer` can have any length.
A *vector* has its length in its type:

```idris
import Data.Vect

rgb : Vect 3 Integer
rgb = [255, 128, 0]
```

`Vect 3 Integer` is the type of vectors with exactly three integers.
A type that depends on a value, here the number `3`, is called a *dependent type*.

A wrong length is an error when the program is compiled:

```idris
broken : Vect 2 Integer
broken = [255, 128, 0] -- Error: Mismatch between:
```

### Lengths in function types

Like a list, a vector is either `[]`, or `x :: xs`.
`[]` has the length `0`, and `x :: xs` has one more than `xs`, written `S n`.

The type of a function on vectors says what happens to the length:

```idris
doubleAll : Vect n Integer -> Vect n Integer
doubleAll [] = []
doubleAll (x :: xs) = 2 * x :: doubleAll xs

addInFront : a -> Vect n a -> Vect (S n) a
addInFront x xs = x :: xs
```

```idris
doubleAll rgb -- => [510, 256, 0]
```

`n` is a variable, like `a`, but it stands for a number and not for a type: these functions work for any length.

If you forget an element, or add one too many, the compiler reports it.

`Vect (S n) a` is a vector with at least one element.
So a function that takes one does not need a clause for `[]`:

```idris
firstOf : Vect (S n) a -> a
firstOf (x :: _) = x
```

In the same way, `Vect (S (S n)) a` has at least two.

### Functions in `Data.Vect`

```idris
head rgb -- => 255
tail rgb -- => [128, 0]
map (+ 1) rgb -- => [256, 129, 1]
zipWith (+) rgb [0, 100, 200] -- => [255, 228, 200]
rgb ++ [9, 9] -- => [255, 128, 0, 9, 9]
```

- `head` and `tail` accept only a vector that is not empty.
- `map` keeps the length.
- `zipWith` combines two vectors of the same length, element by element, with a function.
  Here, the function is the operator `+`, in parentheses.
- `++` adds the lengths.
