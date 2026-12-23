# Introduction

## Fin

`Fin n` is the type of the numbers from `0` to `n - 1`.
These are exactly the positions in a vector of length `n`:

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

`index` takes a `Fin 4` here, so a position that does not exist is an error when the program is compiled.
That is why `index` does not have to return a `Maybe`.

```idris
fifth : Fin 4
fifth = 4 -- Error: Can't find an implementation for So
```

### Changing an element

```idris
replaceAt 1 "SUMMER" seasons -- => ["spring", "SUMMER", "autumn", "winter"]
updateAt 2 (++ "!") seasons -- => ["spring", "summer", "autumn!", "winter"]
```

### The constructors

`FZ` is zero, and `FS` adds one, like the `Z` and `S` of `Nat`.
The REPL uses them to show the values:

```idris
the (Fin 4) 2 -- => FS (FS FZ)
```

In your code, you can write literals, also in patterns.

### From other numbers

A number that comes from outside may be too large, so the conversion gives a `Maybe`.
The second argument is the limit:

```idris
natToFin 3 4 -- => Just (FS (FS (FS FZ)))
natToFin 4 4 -- => Nothing
integerToFin (-1) 4 -- => Nothing
finToNat (the (Fin 4) 3) -- => 3
```

### Going round

`finS` moves on by one, and starts again at `0` after the largest value, like the hours on a clock:

```idris
finS (the (Fin 4) 1) -- => FS (FS FZ)
finS (the (Fin 4) 3) -- => FZ
```
