# About

The *natural numbers* are the whole numbers from `0` up.
Their type is [`Nat`][ref-api-nat], and it is an ordinary [data type][concept-data-types]:

```text
data Nat = Z | S Nat
```

- `Z` is zero;
- `S k` is the *successor* of `k`, which means `k + 1`.

So `3` is `S (S (S Z))`, and Idris treats the two as the same value:

```idris
S (S (S Z)) -- => 3
the Nat 3 -- => 3
```

Compare this with a list: `Z` is like `[]`, and `S` is like `::` without an element.

## Matching and recursion

`Z` and `S k` are patterns that cover every `Nat`.
In `S k`, the name `k` stands for the number that is one smaller:

```idris
countdown : Nat -> List Nat
countdown Z = [0]
countdown (S k) = S k :: countdown k
```

```idris
countdown 3 -- => [3, 2, 1, 0]
```

`k` is the smaller number that the recursion continues with, so there is no need to subtract.
There is also no need to think about negative numbers, because there are none.

If you need the number itself, write `S k` again, or give the whole pattern a name with `@`:

```idris
factorial : Nat -> Nat
factorial Z = 1
factorial n@(S k) = n * factorial k
```

```idris
factorial 5 -- => 120
```

Literals work as patterns too, and `S` can be nested.
`S (S k)` matches every number from `2` up, so this function goes down in steps of two:

```idris
isEven : Nat -> Bool
isEven 0 = True
isEven 1 = False
isEven (S (S k)) = isEven k
```

```idris
isEven 10 -- => True
```

Two numbers can be taken down together:

```idris
atMost : Nat -> Nat -> Bool
atMost Z _ = True
atMost (S _) Z = False
atMost (S j) (S k) = atMost j k
```

```idris
atMost 2 3 -- => True
```

## Arithmetic

`+`, `*`, the comparisons, `min` and `max` work as for other numbers.
Subtraction does not, since the result might be negative:

```idris
change : Nat -> Nat -> Nat
change paid price = paid - price -- Error: Can't find an implementation for Neg Nat.
```

`minus` stops at `0`:

```idris
minus 10 7 -- => 3
minus 7 10 -- => 0
```

If you need to know that the result would have been negative, compare the numbers first, or use `Integer`.

`div`, `mod` and `power` are in [`Data.Nat`][ref-api-data-nat]:

```idris
import Data.Nat

digitCount : Nat -> Nat
digitCount n = if n < 10 then 1 else 1 + digitCount (div n 10)
```

```idris
digitCount 2026 -- => 4
power 2 10 -- => 1024
```

## Converting

`cast` converts a `Nat` to another type of number:

```idris
average : Nat -> Nat -> Double
average sum count = cast sum / cast count
```

```idris
average 7 2 -- => 3.5
```

`natToInteger` and `integerToNat` do the same for `Integer`, and say so in their names.
A negative `Integer` becomes `0`:

```idris
integerToNat 5 -- => 5
integerToNat (-5) -- => 0
```

## Is this not very slow?

If `1000000` were stored as a million nested constructors, it would be.
The compiler knows about `Nat`, and stores it as an ordinary large integer.
`+`, `*` and comparisons are as fast as those of `Integer`.

Only your own recursion takes a step for each number, and evaluation at the REPL can be slow for large ones.

## When to use `Nat`

Use `Nat` for counting: lengths, sizes, positions and numbers of repetitions.
The library does the same, as you have seen in `length`.

Use `Integer` for calculations with differences, or with numbers that may be negative.

The real reason for `Nat` is that its form is so simple.
Idris can reason about it, and so types can mention numbers, as in the [Vectors concept][concept-vectors].

[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-data-nat]: https://idris-lang.github.io/Idris2/base/docs/Data.Nat.html
[ref-api-nat]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html#Prelude.Types.Nat
