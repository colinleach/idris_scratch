# Introduction

## Either

A `Maybe` can say that there is no result, but not why.
`Either` can.

An `Either String Integer` is one of two things:

- `Left message`, which holds a `String`;
- `Right number`, which holds an `Integer`.

By convention, `Right` holds the result, and `Left` the error.

```idris
divide : Integer -> Integer -> Either String Integer
divide _ 0 = Left "division by zero"
divide x y = Right (div x y)
```

```idris
divide 17 5 -- => Right 3
divide 17 0 -- => Left "division by zero"
```

Match on both constructors to use the result:

```idris
report : Either String Integer -> String
report (Left message) = "Error: \{message}"
report (Right number) = "The result is \{show number}."
```

```idris
report (divide 17 5) -- => "The result is 3."
```

### An error type of your own

A data type can list exactly what can go wrong:

```idris
data OrderError
  = OutOfStock
  | TooMany Nat

order : (stock : Nat) -> (wanted : Nat) -> Either OrderError Nat
order 0 _ = Left OutOfStock
order stock wanted =
  if wanted > stock then Left (TooMany stock) else Right (minus stock wanted)
```

```idris
order 5 2 -- => Right 3
order 5 8 -- => Left (TooMany 5)
```

`(stock : Nat)` means the same as `Nat`, with a name for the reader.

### One check after another

To carry on only if a check succeeds, match on its result, and pass on a `Left` unchanged:

```idris
orderTwice : Nat -> Nat -> Either OrderError Nat
orderTwice stock wanted =
  case order stock wanted of
    Left error => Left error
    Right remaining => order remaining wanted
```

```idris
orderTwice 5 2 -- => Right 1
orderTwice 5 3 -- => Left (TooMany 2)
```
