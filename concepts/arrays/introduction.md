# Introduction

An *array* is a row of numbered places in memory.
Reading or changing any one of them takes the same short time, however large the array is.

Positions start at `0`.
Reading gives a `Maybe`, which is `Nothing` if nothing was written there, or if the position is outside the array.

## Arrays in `IO`

`IOArray` is like a row of mutable references:

```idris
import Data.IOArray

inIO : IO ()
inIO = do
  scores <- newArray 3
  _ <- writeArray scores 0 "ten"
  readArray scores 0 >>= printLn
```

```idris
:exec inIO -- => Just "ten"
```

`writeArray` returns `False` if the position is outside the array, and `_ <-` ignores this.

## Linear arrays

Positions have the type `Int` here, a whole number of 64 bits.

A pure function can change an array in place too, if every version of it is used *exactly once*.
Then nobody can notice the change.
The quantity `1` makes this promise:

```idris
import Data.Linear.Array

set : Int -> a -> (1 arr : LinArray a) -> LinArray a
set position x arr =
  let (_ # arr') = write arr position x
  in arr'

scores : IArray String
scores = newArray 3 (\arr => toIArray (set 1 "seven" (set 0 "ten" arr)) id)
```

```idris
:exec printLn (read scores 1) -- => Just "seven"
```

- `newArray` passes a new array to a function, and returns the result of that function.
- `write` uses up `arr`, and gives back a `Bool` and the array, joined by `#`.
  From then on, the array has the new name `arr'`.
- `toIArray` ends the changes, and makes an array of type `IArray`, which can only be read, but as often as you like.
  It passes this array to a function, and `id` just returns it unchanged.

Use `:exec` to look at the results, since the REPL alone does not carry out the operations.
