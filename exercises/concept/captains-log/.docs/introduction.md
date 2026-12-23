# Introduction

## Randomness

A function in Idris always gives the same result for the same arguments, so choosing something at random is an `IO` action.
The module is `System.Random`.

### Numbers in a range

`randomRIO` takes a pair with the smallest and the largest number:

```idris
import System.Random

rollDie : IO Int32
rollDie = randomRIO (1, 6)

randomPrice : IO Double
randomPrice = randomRIO (0.5, 9.5)
```

It works for only two types, `Double` and `Int32`.
An `Int32` is a whole number of 32 bits.
Use `cast` or `show` to convert the result.

`rollDie` is not a number, but an action that gives one.
Each time it is carried out, the result may be different:

```idris
rollTwo : IO String
rollTwo = do
  first <- rollDie
  second <- rollDie
  pure "You rolled \{show first} and \{show second}."
```

Where nothing says which type of number is wanted, write it, as in `randomRIO (the Int32 1000, 9999)`.
Otherwise, the message is `Can't find an implementation for Random Integer.`

### Choosing from a list

`rndSelect` picks one element of a list.
It needs `import Data.List` as well:

```idris
import Data.List

randomColor : IO String
randomColor = rndSelect ["red", "green", "blue"]
```

The list must not be empty, and Idris checks this when it compiles, so the list has to be written out, or defined with `public export` or in the same file.
