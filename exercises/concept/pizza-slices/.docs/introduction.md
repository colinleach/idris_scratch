# Introduction

## Maybe

Some functions have no answer for some of their arguments.
Idris has no null.
Instead, the type says that a value may be missing.

A value of type `Maybe Integer` is one of two things:

- `Just n`, which holds the `Integer` `n`;
- `Nothing`.

```idris
half : Integer -> Maybe Integer
half n = if mod n 2 == 0 then Just (div n 2) else Nothing
```

```idris
half 10 -- => Just 5
half 7 -- => Nothing
```

Other types work in the same way, as in `Maybe String` or `Maybe Double`.

### Using the value

A `Maybe Integer` is not an `Integer`, so you cannot calculate with it directly.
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

A function with two `Maybe` parameters can match on both:

```idris
add : Maybe Integer -> Maybe Integer -> Maybe Integer
add (Just x) (Just y) = Just (x + y)
add _ _ = Nothing
```

`fromMaybe`, from the module `Data.Maybe`, returns the value, or a default if there is none:

```idris
import Data.Maybe
```

```idris
fromMaybe 0 (half 10) -- => 5
fromMaybe 0 (half 7) -- => 0
```

### Reading numbers

`parseInteger` and `parseDouble`, from `Data.String`, read a number from a string, which may fail:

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
