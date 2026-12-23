# About

A *tuple* holds a fixed number of values, which can have different types.
Parentheses and commas make both the value and its type:

```idris
player : (String, Integer)
player = ("Ada", 42)
```

A tuple of two values is also called a *pair*.

## Taking a tuple apart

[Pattern matching][concept-pattern-matching] gives names to the parts:

```idris
scoreLine : (String, Integer) -> String
scoreLine (name, score) = "\{name}: \{show score}"
```

```idris
scoreLine player -- => "Ada: 42"
```

`scoreLine` has *one* parameter, which is a pair.
This is different from a function with two parameters:

```idris
scoreLine' : String -> Integer -> String
scoreLine' name score = "\{name}: \{show score}"
```

```idris
scoreLine' "Ada" 42 -- => "Ada: 42"
```

Functions with separate parameters are more usual in Idris.
Use a tuple when the values belong together.

For a pair, `fst` and `snd` return the first and the second part:

```idris
fst player -- => "Ada"
snd player -- => 42
```

For longer tuples, use a pattern.

## Returning several values

A function has a single result, but it can be a tuple:

```idris
hoursAndMinutes : Integer -> (Integer, Integer)
hoursAndMinutes minutes = (div minutes 60, mod minutes 60)
```

```idris
hoursAndMinutes 135 -- => (2, 15)
```

A pattern in a `let` takes such a result apart:

```idris
duration : Integer -> String
duration minutes =
  let (h, m) = hoursAndMinutes minutes
  in "\{show h}h \{show m}m"
```

```idris
duration 135 -- => "2h 15m"
```

`let` is covered in the [Local Definitions concept][concept-local-definitions].

## Matching on two values at once

To choose by two values in a `case`, put them in a tuple:

```idris
fizzBuzz : Integer -> String
fizzBuzz n =
  case (mod n 3, mod n 5) of
    (0, 0) => "FizzBuzz"
    (0, _) => "Fizz"
    (_, 0) => "Buzz"
    _ => show n
```

```idris
fizzBuzz 10 -- => "Buzz"
```

## Comparing and showing

`==` compares part by part.
`<` compares the first parts, and goes on to the next only if they are equal:

```idris
(1, "b") == (1, "b") -- => True
(1, "b") < (2, "a") -- => True
```

`show` works if it works on every part:

```idris
show (1, True) -- => "(1, True)"
```

## Longer tuples

A tuple can have three or more parts, as in `(1, "two", True)`.
It is really a pair whose second part is another tuple, so the inner parentheses make no difference:

```idris
(1, ("two", True)) -- => (1, ("two", True))
(1, ("two", True)) == (1, "two", True) -- => True
snd (1, "two", True) -- => ("two", True)
```

So `snd` returns everything but the first part.

Two tuples with a different number of parts have different types.
For values that all have one type, and whose number can vary, use a [list][concept-lists].

The parts of a tuple have no names, which soon becomes confusing.
For more than two or three, a [record][concept-records] is clearer.

## The empty tuple

`()` is a type with exactly one value, which is written `()` as well.
It is called *unit*, and is used where a value is needed but there is nothing to say, as in the [IO concept][concept-io].

[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-local-definitions]: https://exercism.org/tracks/idris/concepts/local-definitions
[concept-pattern-matching]: https://exercism.org/tracks/idris/concepts/pattern-matching
[concept-records]: https://exercism.org/tracks/idris/concepts/records
