# About

A `List Integer` can have any length.
A *vector* has its length in its type:

```idris
import Data.Vect

rgb : Vect 3 Integer
rgb = [255, 128, 0]
```

`Vect 3 Integer` is the type of vectors with exactly three integers.
A type that depends on a *value*, here the number `3`, is called a [*dependent type*][ref-docs-dependent].
This is what sets Idris apart from most other languages.

The type is in the module [`Data.Vect`][ref-api-vect].

A wrong length is an error when the program is compiled:

```idris
broken : Vect 2 Integer
broken = [255, 128, 0] -- Error: Mismatch between:
```

## Two constructors

Like a list, a vector is either empty, or one element in front of another vector:

```text
data Vect : Nat -> Type -> Type where
  Nil  : Vect 0 a
  (::) : a -> Vect n a -> Vect (S n) a
```

Each constructor says which length it makes.
`[]` has the length `0`.
If `xs` has the length `n`, then `x :: xs` has the length `S n`, which is [one more][concept-natural-numbers].

## Lengths in function types

The type of a function on vectors can say what happens to the length.

```idris
map (+ 1) rgb -- => [256, 129, 1]
zipWith (+) rgb [0, 100, 200] -- => [255, 228, 200]
rgb ++ [9, 9] -- => [255, 128, 0, 9, 9]
```

| Function | Type | Meaning |
| -------- | ---- | ------- |
| `zipWith` | `(a -> b -> c) -> Vect n a -> Vect n b -> Vect n c` | same length for all three |
| `++` | `Vect m a -> Vect n a -> Vect (m + n) a` | the lengths are added |
| `reverse` | `Vect n a -> Vect n a` | the length stays |
| `head` | `Vect (S n) a -> a` | at least one element |
| `tail` | `Vect (S n) a -> Vect n a` | one element fewer |

`head` for a list has to deal with an empty list somehow.
For a vector, it cannot be called with one at all:

```idris
nothing : Vect 0 Integer
nothing = []

noHead : Integer
noHead = Vect.head nothing -- Error: Mismatch between: 0 and S ?len.
```

There is no error to handle when the program runs, because the mistake never gets that far.

## Writing functions

Write them as for lists, with a type that tells what happens to the length:

```idris
doubleAll : Vect n Integer -> Vect n Integer
doubleAll [] = []
doubleAll (x :: xs) = 2 * x :: doubleAll xs
```

Now the compiler finds a whole class of mistakes.
This version forgets an element:

```idris
doubleAll' : Vect n Integer -> Vect n Integer
doubleAll' [] = []
doubleAll' (x :: xs) = doubleAll' xs -- Error: Mismatch between:
```

### Impossible cases

With two vectors of the same length, two clauses are enough:

```idris
pairUp : Vect n a -> Vect n b -> Vect n (a, b)
pairUp [] [] = []
pairUp (x :: xs) (y :: ys) = (x, y) :: pairUp xs ys
```

One empty and one not would need `n` to be `0` and `S k` at the same time.
Idris sees that this cannot be, and does not ask for a clause.

In the same way, `Vect (S n) a` needs only the clause for `::`:

```idris
swapFirstTwo : Vect (S (S n)) a -> Vect (S (S n)) a
swapFirstTwo (x :: y :: rest) = y :: x :: rest
```

```idris
swapFirstTwo rgb -- => [128, 255, 0]
```

## Using the length

To use `n` in the definition, write it as an [implicit argument][concept-implicit-arguments]:

```idris
average : {n : Nat} -> Vect (S n) Double -> Double
average xs = sum xs / cast (S n)
```

```idris
average [1, 2, 6] -- => 3.0
```

There is no division by zero here, because the vector cannot be empty.

## More functions

```idris
the (Vect 3 Char) (replicate 3 'x') -- => ['x', 'x', 'x']
take 2 rgb -- => [255, 128]
drop 2 rgb -- => [0]
insertAt 1 9 rgb -- => [255, 9, 128, 0]
deleteAt 0 rgb -- => [128, 0]
last rgb -- => 0
init rgb -- => [255, 128]
snoc rgb 9 -- => [255, 128, 0, 9]
```

`init` leaves out the last element, and `snoc` adds one at the end, which is `::` from the other side.

The type of `take` is `(n : Nat) -> Vect (n + m) a -> Vect n a`.
So there have to be at least `n` elements, and `take 5 rgb` is an error.

The [Fin concept][concept-fin] shows how to use positions safely.

## Vectors and lists

```idris
toList rgb -- => [255, 128, 0]
fromList [1, 2] -- => [1, 2]
toVect 2 [1, 2] -- => Just [1, 2]
toVect 2 [1, 2, 3] -- => Nothing
```

The type of `fromList` is `(xs : List a) -> Vect (length xs) a`.
When the list is known only while the program runs, use `toVect` to check that the length is right.

A filter does not know in advance how many elements remain.
The [Dependent Pairs concept][concept-dependent-pairs] deals with that.

## When the lengths do not match

`Mismatch between: m and n` sometimes appears where the lengths are in fact equal:

```idris
flipped : Vect n a -> Vect m a -> Vect (m + n) a
flipped xs ys = xs ++ ys -- Error: Mismatch between: m and n.
```

The result of `xs ++ ys` has the length `n + m`.
It is equal to `m + n`, but the compiler does not know this law of arithmetic.
It only calculates, and with unknown numbers there is nothing to calculate.
You have to prove it, as in the [Equality Proofs concept][concept-equality-proofs], or write the type as `n + m`.

Use a vector when a function relies on the length.
Otherwise a [list][concept-lists] is simpler.

[concept-dependent-pairs]: https://exercism.org/tracks/idris/concepts/dependent-pairs
[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[concept-fin]: https://exercism.org/tracks/idris/concepts/fin
[concept-implicit-arguments]: https://exercism.org/tracks/idris/concepts/implicit-arguments
[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[ref-api-vect]: https://idris-lang.github.io/Idris2/base/docs/Data.Vect.html
[ref-docs-dependent]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#dependent-types
