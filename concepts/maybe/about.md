# About

Some functions have no answer for some of their arguments: a string may not contain a number, and a search may find nothing.

In Java and JavaScript, such a function might return `null`, and in Python `None`.
If the caller forgets to check, the program fails later, somewhere else.

Idris has no null.
Instead, the type says that a value may be missing:

```text
data Maybe a = Nothing | Just a
```

[`Maybe`][ref-api-maybe] is a [data type][concept-data-types] with two constructors:

- `Just x` holds the value `x`;
- `Nothing` says that there is none.

The `a` stands for any type, so `Maybe Integer` may hold an `Integer`, and `Maybe String` a `String`.
`Maybe` alone is not a type.

```idris
half : Integer -> Maybe Integer
half n = if mod n 2 == 0 then Just (div n 2) else Nothing
```

```idris
half 10 -- => Just 5
half 7 -- => Nothing
```

## Using the value

A `Maybe Integer` is not an `Integer`, so you cannot calculate with it:

```idris
quarter' : Integer -> Integer
quarter' n = half n + 1 -- Error: Mismatch between: Maybe Integer and Integer.
```

This is the point of `Maybe`: the compiler does not let you forget the case where there is nothing.
Match on both constructors:

```idris
describeHalf : Integer -> String
describeHalf n =
  case half n of
    Just h => "Half of it is \{show h}."
    Nothing => "It is odd."
```

```idris
describeHalf 10 -- => "Half of it is 5."
describeHalf 7 -- => "It is odd."
```

## A default value

`fromMaybe`, from the module [`Data.Maybe`][ref-api-data-maybe], returns the value, or a default if there is none:

```idris
import Data.Maybe
```

```idris
fromMaybe 0 (half 10) -- => 5
fromMaybe 0 (half 7) -- => 0
```

The default must have the same type as the value.

`maybe`, which needs no import, takes a default, a function to apply to the value, and the `Maybe`:

```idris
maybe "odd" show (half 10) -- => "5"
maybe "odd" show (half 7) -- => "odd"
```

In both functions, the default is worked out only if it is needed.

## Reading numbers

`parseInteger` and `parseDouble`, from [`Data.String`][ref-api-data-string], read a number from a string:

```idris
import Data.String

readAge : String -> Maybe Integer
readAge input = parseInteger input
```

```idris
readAge "42" -- => Just 42
readAge "forty-two" -- => Nothing
parseDouble "2.5" -- => Just 2.5
```

`parseInteger` can return several types of number, so something must say which: here it is the signature of `readAge`.
Both functions ignore spaces around the number.

Compare this with `cast`, which returns `0` for a string that is not a number.

## Other functions

| Function | From | Result |
| -------- | ---- | ------ |
| `isJust m` | `Data.Maybe` | `True` for `Just`, `False` for `Nothing` |
| `isNothing m` | `Data.Maybe` | the opposite |
| `m1 <\|> m2` | the prelude | `m1` if it is a `Just`, and otherwise `m2` |

```idris
half 7 <|> half 8 -- => Just 4
```

If you test with `isJust` and then need the value, use pattern matching instead, which does both at once.

`==` works on `Maybe` if it works on the values inside:

```idris
half 10 == Just 5 -- => True
```

`<` and `>` work in the same way, and `Nothing` is smaller than any `Just`:

```idris
Nothing < Just 0 -- => True
```

## Several steps

A function that takes two `Maybe` values can match on both:

```idris
addAges : Maybe Integer -> Maybe Integer -> Maybe Integer
addAges (Just x) (Just y) = Just (x + y)
addAges _ _ = Nothing
```

```idris
addAges (readAge "30") (readAge "12") -- => Just 42
addAges (readAge "30") (readAge "?") -- => Nothing
```

For longer chains there are shorter ways, in the [Functors][concept-functors], [Applicatives][concept-applicatives] and [Monads][concept-monads] concepts.

`Nothing` does not say *why* there is no value.
To report a reason, use [`Either`][concept-either].

[concept-applicatives]: https://exercism.org/tracks/idris/concepts/applicatives
[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-either]: https://exercism.org/tracks/idris/concepts/either
[concept-functors]: https://exercism.org/tracks/idris/concepts/functors
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[ref-api-data-maybe]: https://idris-lang.github.io/Idris2/base/docs/Data.Maybe.html
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[ref-api-maybe]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html#Prelude.Types.Maybe
