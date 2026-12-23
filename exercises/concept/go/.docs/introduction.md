# Introduction

## Monads

Often each step of a calculation needs the result of the step before, and any of them may fail:

```idris
half : Integer -> Either String Integer
half n = if mod n 2 == 0 then Right (div n 2) else Left "\{show n} is odd"

notNegative : Integer -> Either String Integer
notNegative n = if n < 0 then Left "\{show n} is negative" else Right n
```

### `>>=`

The operator `>>=`, pronounced "bind", connects such steps:

```idris
quarter : Integer -> Either String Integer
quarter n = notNegative n >>= half >>= half
```

```idris
quarter 12 -- => Right 3
quarter 10 -- => Left "5 is odd"
quarter (-4) -- => Left "-4 is negative"
```

If the left side is a `Right`, its value is passed to the function on the right side.
If it is a `Left`, the function is not called, and the `Left` is the result.

For `Maybe`, it does the same with `Just` and `Nothing`.
Types with this operator implement the interface `Monad`.

### `do` notation

When a later step needs several of the earlier results, `do` notation is easier to read:

```idris
sumOfHalves : Integer -> Integer -> Either String Integer
sumOfHalves a b = do
  x <- half a
  y <- half b
  let sum = x + y
  when (sum > 100) (Left "too large")
  pure sum
```

```idris
sumOfHalves 6 8 -- => Right 7
sumOfHalves 6 7 -- => Left "7 is odd"
sumOfHalves 200 8 -- => Left "too large"
```

- `x <- step` runs the step, and names the value in its `Right`.
- `let` names an ordinary value, without an `in`.
- A step without `<-` is there only because it may fail.
  Its result must be `()`, the value that says nothing, so give every other result a name.
  If you forget, the message is like `Mismatch between: Integer and ().`
  `when` runs such a step only if its condition is `True`.
- The last line is the result, which has to be an `Either` too.
  `pure` makes one from an ordinary value.

The steps must start in the same column.
As soon as one of them gives a `Left`, that is the result, and the rest is skipped.
