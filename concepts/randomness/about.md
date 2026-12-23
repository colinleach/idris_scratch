# About

A function in Idris always gives the same result for the same arguments, so there can be no function that returns a random number.
Choosing one is an effect, and so it is an [`IO`][concept-io] action.

The module is [`System.Random`][ref-api-random], in the package `contrib`:

```idris
import System.Random
```

The computer does not choose at random at all: it calculates numbers that look random, and are called [*pseudorandom*][wiki-prng].
That is good enough for games and simulations, but not for passwords or encryption.

## Numbers in a range

```idris
rollDie : IO Int32
rollDie = randomRIO (1, 6)

randomPrice : IO Double
randomPrice = randomRIO (0.5, 9.5)
```

`randomRIO` takes a pair with the smallest and the largest number.
Both `1` and `6` are possible results of `rollDie`.

It works for only two types, `Int32` and `Double`.
For another type, convert the result:

```idris
rollInteger : IO Integer
rollInteger = cast <$> rollDie
```

`<$>` applies a function to the result of an action, as in the [Functors concept][concept-functors].

`rollDie` is not a number, but an action that gives one.
Each time it is carried out, the result may be different:

```idris
rollTwo : IO Int32
rollTwo = do
  first <- rollDie
  second <- rollDie
  pure (first + second)
```

`randomIO` gives any `Int32`, or a `Double` between 0 and 1.
This makes something happen with a given probability:

```idris
withProbability : Double -> IO Bool
withProbability p = do
  x <- randomIO
  pure (x < p)
```

## Choosing from a list

`rndSelect` picks one element:

```idris
import Data.List

randomColour : IO String
randomColour = rndSelect ["red", "green", "blue"]
```

It needs `import Data.List` as well.

The list must not be empty, and Idris checks this when it compiles.
For a list that is known only when the program runs, match on it first, and give a default:

```idris
pickOr : a -> List a -> IO a
pickOr fallback [] = pure fallback
pickOr _ (x :: xs) = rndSelect (x :: xs)
```

In the second clause, Idris sees that the list has at least one element.
The [Proof Arguments concept][concept-proof-arguments] explains how.

## Several at once

`traverse` carries out an action for each element of a list, and collects the results:

```idris
rollMany : Nat -> IO (List Int32)
rollMany count = traverse (\_ => rollDie) (List.replicate count ())
```

`List.replicate count ()` is a list with `count` elements, which are ignored.

## Text and codes

Build other random things from numbers and choices:

```idris
randomLetter : IO Char
randomLetter = do
  offset <- randomRIO (0, 25)
  pure (chr (ord 'A' + cast (the Int32 offset)))

randomPlate : IO String
randomPlate = do
  letter <- randomLetter
  number <- randomRIO (the Int32 1000, 9999)
  pure "\{pack [letter]}-\{show number}"
```

`the Int32` is needed where nothing else says which type of number is wanted.

## Without `IO`

A pure function cannot give a random number, but it can calculate the next pseudorandom number from the last one:

```idris
nextSeed : Bits32 -> Bits32
nextSeed seed = seed * 1103515245 + 12345
```

```idris
nextSeed 1 -- => 1103527590
nextSeed (nextSeed 1) -- => 2524885223
```

The first number is called the *seed*.
The same seed always gives the same numbers, which helps to repeat a simulation exactly.
Each seed has to be passed on to the next step, a job for the [State monad][concept-state].

## Testing

A test cannot know the result in advance, but it can check what must always be true:

```idris
isValidRoll : IO Bool
isValidRoll = do
  roll <- rollDie
  pure (1 <= roll && roll <= 6)
```

```idris
:exec isValidRoll >>= printLn -- => True
```

It also helps to keep the random part small.
Put the rules of a game into ordinary functions that take the numbers as arguments, and test those.

[concept-functors]: https://exercism.org/tracks/idris/concepts/functors
[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[concept-state]: https://exercism.org/tracks/idris/concepts/state
[ref-api-random]: https://idris-lang.github.io/Idris2/contrib/docs/System.Random.html
[wiki-prng]: https://en.wikipedia.org/wiki/Pseudorandom_number_generator
