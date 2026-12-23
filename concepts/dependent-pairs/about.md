# About

What is the type of a filter for [vectors][concept-vectors]?
The result has some length, but nobody can say which before the function has run:

```idris
import Data.Vect

evens : Vect n Integer -> Vect n Integer
evens [] = []
evens (x :: xs) = if mod x 2 == 0 then x :: evens xs else evens xs -- Error: Mismatch between:
```

The answer is to return the length *together with* the vector.

## A pair whose second type depends on the first value

```idris
some : (n ** Vect n Integer)
some = (3 ** [10, 20, 30])
```

`(n ** Vect n Integer)` is the type of a [*dependent pair*][ref-docs-dpair]: a number `n`, and a vector of just that length.
Read it as "a vector of integers, of some length `n`".

In an ordinary [tuple][concept-tuples], the two types have nothing to do with each other.
Here the compiler checks that the parts belong together:

```idris
wrong : (n ** Vect n Integer)
wrong = (3 ** [10, 20]) -- Error: When unifying:
```

## Making one

If Idris can work out the first part from the second, write `_` for it:

```idris
other : (n ** Vect n Integer)
other = (_ ** [1, 2])
```

```idris
other -- => (2 ** [1, 2])
```

Now the filter can be written:

```idris
evensOf : Vect n Integer -> (m ** Vect m Integer)
evensOf [] = (_ ** [])
evensOf (x :: xs) =
  let (_ ** rest) = evensOf xs
  in if mod x 2 == 0 then (_ ** x :: rest) else (_ ** rest)
```

```idris
evensOf [1, 2, 3, 4] -- => (2 ** [2, 4])
```

`filter` from `Data.Vect` has this type too:

```idris
Vect.filter (> 1) [1, 2, 3] -- => (2 ** [2, 3])
```

## Taking one apart

Match on it, as with a tuple:

```idris
report : (n ** Vect n Integer) -> String
report (n ** numbers) = "\{show n} numbers, with the sum \{show (sum numbers)}"
```

```idris
report (evensOf [1, 2, 3, 4]) -- => "2 numbers, with the sum 6"
```

Matching on the length as well tells which vectors are possible:

```idris
firstOr : a -> (n ** Vect n a) -> a
firstOr fallback (Z ** _) = fallback
firstOr _ (S _ ** (x :: _)) = x
```

In the last clause the vector cannot be empty, so `[]` does not have to be handled.

`fst` and `snd` give the two parts:

```idris
fst (evensOf [1, 2, 4]) -- => 2
snd (evensOf [1, 2, 4]) -- => [2, 4]
```

The type of `snd pair` is `Vect (fst pair) Integer`.

To carry on with a certain length, compare it with the one you need, as in the [Decidable Equality concept][concept-decidable-equality], or turn the vector into a list with `toList`, and use `toVect` with the length that you need.

## Changing the first part

A function that changes the vector can give a new length:

```idris
addFirst : a -> (n ** Vect n a) -> (n ** Vect n a)
addFirst x (_ ** xs) = (_ ** x :: xs)
```

The two `n` are not related: each belongs to its own pair.

## Not only for lengths

The first part can be any value, and the second type any type that depends on it.
With a [function that returns a type][concept-type-level-functions], a list can hold values of different types:

```idris
data Kind = Age | Name

Info : Kind -> Type
Info Age = Nat
Info Name = String

entries : List (kind ** Info kind)
entries = [(Age ** 36), (Name ** "Ada")]

showEntry : (kind ** Info kind) -> String
showEntry (Age ** n) = "age \{show n}"
showEntry (Name ** s) = "name \{s}"
```

```idris
map showEntry entries -- => ["age 36", "name Ada"]
```

The second part can also be a proof about the first one, as in the [Proof Arguments concept][concept-proof-arguments].

## Relatives

`(n ** Vect n Integer)` is short for `DPair Nat (\n => Vect n Integer)`.

The module [`Data.DPair`][ref-api-dpair] has two variants, in which one part is [erased][concept-quantities] when the program runs:

- `Subset` keeps the value and erases the second part, which suits proofs;
- `Exists` erases the first part and keeps the second.

A [record][concept-records] can do the same with names, since the type of a field can mention the fields before it:

```idris
record Deck where
  constructor MkDeck
  size : Nat
  cards : Vect size Integer
```

```idris
(MkDeck 2 [7, 8]).cards -- => [7, 8]
```

[concept-decidable-equality]: https://exercism.org/tracks/idris/concepts/decidable-equality
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[concept-quantities]: https://exercism.org/tracks/idris/concepts/quantities
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[concept-type-level-functions]: https://exercism.org/tracks/idris/concepts/type-level-functions
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-dpair]: https://idris-lang.github.io/Idris2/base/docs/Data.DPair.html
[ref-docs-dpair]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#dependent-pairs
