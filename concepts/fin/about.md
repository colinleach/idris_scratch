# About

Looking up an element by its position can go wrong: the position may be too large.
Many languages stop with an error in that case, or return a special value.

Idris can rule it out.
[`Fin n`][ref-api-fin] is the type of the numbers from `0` to `n - 1`, which are exactly the positions in a [vector][concept-vectors] of length `n`:

```idris
import Data.Fin
import Data.Vect

seasons : Vect 4 String
seasons = ["spring", "summer", "autumn", "winter"]
```

```idris
index 0 seasons -- => "spring"
index 3 seasons -- => "winter"
```

The type of `index` is `Fin n -> Vect n a -> a`.
There is no `Maybe`, since it cannot fail.

A literal that is too large is an error when the program is compiled:

```idris
fifth : Fin 4
fifth = 4 -- Error: Can't find an implementation for So
```

## The constructors

```text
data Fin : Nat -> Type where
  FZ : Fin (S k)
  FS : Fin k -> Fin (S k)
```

`FZ` is zero, and `FS` adds one.
They resemble the `Z` and `S` of [`Nat`][concept-natural-numbers], and the REPL uses them to show the values:

```idris
the (Fin 4) 2 -- => FS (FS FZ)
show (the (Fin 4) 2) -- => "2"
```

Both constructors make a `Fin (S k)`, so there is no value of type `Fin 0`.
That is right: an empty vector has no positions.

You can match on literals.
When every number is there, the function covers all cases:

```idris
rowName : Fin 3 -> String
rowName 0 = "top"
rowName 1 = "middle"
rowName 2 = "bottom"
```

## Changing an element

```idris
replaceAt 1 "SUMMER" seasons -- => ["spring", "SUMMER", "autumn", "winter"]
updateAt 2 (++ "!") seasons -- => ["spring", "summer", "autumn!", "winter"]
```

`updateAt` applies a function to the element.

## From other numbers

A number that comes from outside may be too large, so the conversion gives a [`Maybe`][concept-maybe]:

```idris
natToFin 3 4 -- => Just (FS (FS (FS FZ)))
natToFin 4 4 -- => Nothing
integerToFin (-1) 4 -- => Nothing
```

The second argument is the limit `n`.

Check once, at the edge of the program, and the rest can rely on it:

```idris
seasonName : Integer -> String
seasonName number =
  case integerToFin number 4 of
    Just position => index position seasons
    Nothing => "there is no season \{show number}"
```

```idris
seasonName 1 -- => "summer"
seasonName 9 -- => "there is no season 9"
```

The way back always works:

```idris
finToNat (the (Fin 4) 3) -- => 3
finToInteger (the (Fin 4) 3) -- => 3
```

## All the positions

`Fin.last` is the largest value, and `allFins` lists them all:

```idris
the (Fin 4) Fin.last -- => FS (FS (FS FZ))
List.allFins 3 -- => [FZ, FS FZ, FS (FS FZ)]
```

`List.` is needed, as there is an `allFins` that makes a vector, too.

## Arithmetic

Arithmetic on `Fin` starts again at `0` when it passes the limit, like the hours on a clock.
`finS` moves on by one in the same way:

```idris
the (Fin 4) (3 + 2) -- => FS FZ
finS (the (Fin 4) 3) -- => FZ
```

Note that `finS` stays in `Fin n`, whereas `FS` makes a `Fin (S n)`:

```idris
nextSeason : Fin 4 -> Fin 4
nextSeason position = finS position
```

`weaken` changes only the type, from `Fin n` to `Fin (S n)`.
`strengthen` goes the other way, and gives a `Maybe`, because the largest value does not fit:

```idris
strengthen (the (Fin 4) 1) -- => Just (FS FZ)
strengthen (the (Fin 4) 3) -- => Nothing
```

## Beyond positions

`Fin n` suits any choice from a fixed number of things, such as the 7 days of a week or the 8 columns of a chess board.
If the things have names, a [data type][concept-data-types] is clearer.

[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-fin]: https://idris-lang.github.io/Idris2/base/docs/Data.Fin.html
