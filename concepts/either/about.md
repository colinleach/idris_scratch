# About

A [`Maybe`][concept-maybe] can say that there is no result, but not why.
[`Either`][ref-api-either] can:

```text
data Either a b = Left a | Right b
```

An `Either String Integer` is one of two things:

- `Left message`, which holds a `String`;
- `Right number`, which holds an `Integer`.

By convention, `Right` holds the result, and `Left` the error.
"Right" also means "correct", which makes this easy to remember.

```idris
divide : Integer -> Integer -> Either String Integer
divide _ 0 = Left "division by zero"
divide x y = Right (div x y)
```

```idris
divide 17 5 -- => Right 3
divide 17 0 -- => Left "division by zero"
```

Other languages use exceptions for this.
Here, the type of the function shows that it can fail, and the caller cannot overlook it.

## Using the result

Match on both constructors:

```idris
report : Either String Integer -> String
report (Left message) = "Error: \{message}"
report (Right number) = "The result is \{show number}."
```

```idris
report (divide 17 5) -- => "The result is 3."
report (divide 17 0) -- => "Error: division by zero"
```

`either` does the same with two functions, one for each side:

```idris
report' : Either String Integer -> String
report' = either ("Error: " ++) (\number => "The result is \{show number}.")
```

```idris
report' (divide 17 5) -- => "The result is 3."
```

## An error type of your own

A string is easy to show, but hard to act on.
A [data type][concept-data-types] lists exactly what can go wrong:

```idris
data OrderError
  = OutOfStock
  | TooMany Nat

order : (stock : Nat) -> (wanted : Nat) -> Either OrderError Nat
order 0 _ = Left OutOfStock
order stock wanted =
  if wanted > stock then Left (TooMany stock) else Right (minus stock wanted)

explain : OrderError -> String
explain OutOfStock = "Sorry, we have none left."
explain (TooMany stock) = "We have only \{show stock}."
```

```idris
order 5 2 -- => Right 3
order 5 8 -- => Left (TooMany 5)
```

The caller can match on the error, and the compiler checks that every kind of error is handled.
The text for the user is made in one place, when it is needed.

## One check after another

To carry on only if a check succeeds, match on its result, and pass on a `Left` unchanged:

```idris
checkedOrder : Nat -> Integer -> Either String Nat
checkedOrder stock wanted =
  if wanted < 0 then Left "The number is negative."
  else case order stock (cast wanted) of
    Left error => Left (explain error)
    Right remaining => Right remaining
```

```idris
checkedOrder 5 8 -- => Left "We have only 5."
checkedOrder 5 (-1) -- => Left "The number is negative."
```

This becomes tedious with many steps.
The [Monads concept][concept-monads] shows a shorter way, and the [Applicatives concept][concept-applicatives] how to collect all the errors.

## Changing one side

`map` applies a function to the value in a `Right`, and `mapFst` to the one in a `Left`:

```idris
map (* 2) (divide 17 5) -- => Right 6
map (* 2) (divide 17 0) -- => Left "division by zero"
mapFst toUpper (divide 17 0) -- => Left "DIVISION BY ZERO"
```

For `toUpper`, this needs `import Data.String`:

```idris
import Data.String
```

## `Data.Either`

[`Data.Either`][ref-api-data-either] has more functions:

```idris
import Data.Either
```

```idris
isRight (divide 17 5) -- => True
eitherToMaybe (divide 17 5) -- => Just 3
maybeToEither "nothing here" (Just 3) -- => Right 3
partitionEithers [Left 'a', Right 1, Left 'b', Right 2] -- => (['a', 'b'], [1, 2])
```

`partitionEithers` separates the two sides of a list of results.

## Not only for errors

`Either a b` can hold any value that has one of two types, with no thought of failure.
A type of your own, with constructors that say what the two cases mean, is usually clearer.

[concept-applicatives]: https://exercism.org/tracks/idris/concepts/applicatives
[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[ref-api-data-either]: https://idris-lang.github.io/Idris2/base/docs/Data.Either.html
[ref-api-either]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html#Prelude.Types.Either
