# About

Idris has several types of number.
Three of them are enough for most programs:

| Type | Values | Example |
| ---- | ------ | ------- |
| `Integer` | whole numbers of any size | `-42` |
| `Nat` | whole numbers from `0` up, of any size | `42` |
| `Double` | 64-bit [floating-point numbers][wiki-double] | `3.14` |

## Literals

A whole number such as `7` can stand for a value of any of these types.
The signature decides which:

```idris
crates : Integer
crates = 7

visitors : Nat
visitors = 7

price : Double
price = 7
```

```idris
crates -- => 7
price -- => 7.0
```

A number with a decimal point is always a `Double`.
It needs a digit on both sides of the point, so write `0.5` and not `.5`.
An exponent is allowed, as in `2.5e3`.

At the REPL there is no signature, so a whole number is taken as an `Integer`.
`the` says which type you want: it takes a type and a value, and returns the value.

```idris
the Double 7 -- => 7.0
```

## Arithmetic

`+` and `*` work on every type of number, and `-` on `Integer` and `Double`.
Both sides must have the same type, which is the type of the result.

```idris
crates * 2 - 1 -- => 13
price * 2 - 0.5 -- => 13.5
```

### Division

`/` divides one `Double` by another:

```idris
the Double (7 / 2) -- => 3.5
```

It does not work on `Integer`.
There, [`div`][ref-api-num] gives the whole part of a division, and `mod` the remainder:

```idris
div 17 5 -- => 3
mod 17 5 -- => 2
```

A function of two arguments can be written between them, in backticks:

```idris
17 `div` 5 -- => 3
```

For negative numbers, the remainder is never negative, and `div` gives the result that fits:

```idris
div (-7) 2 -- => -4
mod (-7) 2 -- => 1
```

In Java and JavaScript, `-7 % 2` is `-1`, while in Python it is `1`.
When the divisor is negative, Python differs as well: `7 % -2` is `-1` there, and `mod 7 (-2)` is `1` here.

Dividing an `Integer` by zero stops the program with an error, while the REPL shows an expression that is not finished.
Dividing a `Double` by zero gives infinity, or "not a number" for `0 / 0`.

### `Nat` and subtraction

`-` does not work on `Nat`, because the result might be negative:

```idris
remaining : Nat
remaining = visitors - 3 -- Error: Can't find an implementation for Neg Nat.
```

Use `minus` instead, which stops at `0`:

```idris
minus visitors 3 -- => 4
minus visitors 10 -- => 0
```

`div` and `mod` work on `Nat` after `import Data.Nat`, a line that goes at the top of the file.
The [Natural Numbers concept][concept-natural-numbers] shows why `Nat` deserves a type of its own.

## Conversion

Numbers never change their type by themselves:

```idris
cost : Double
cost = price * crates -- Error: Mismatch between: Integer and Double.
```

[`cast`][ref-docs-primitive] converts a value to the type that is needed:

```idris
cost : Double
cost = price * cast crates
```

```idris
cost -- => 49.0
```

`cast` works out the target type from the place where it is used.
Where nothing decides it, use `the`:

```idris
the Double (cast crates) -- => 7.0
```

Converting a `Double` to an `Integer` cuts off the part after the point:

```idris
the Integer (cast 3.7) -- => 3
the Integer (cast (-3.7)) -- => -3
```

To round in one direction, use `floor` or `ceiling` first.
Both return a `Double`:

```idris
floor (-3.7) -- => -4.0
ceiling 3.2 -- => 4.0
the Integer (cast (ceiling 3.2)) -- => 4
```

The name `cast` is slightly misleading.
In C or Java, a cast may reinterpret a value or fail when the program runs.
Here it is an ordinary function, which always returns a new value.

Converting a negative `Integer` to a `Nat` gives `0`, so check first if that matters.

## Other functions

```idris
abs (-5) -- => 5
negate 5 -- => -5
sqrt 2.0 -- => 1.4142135623730951
pow 2.0 10.0 -- => 1024.0
```

`sqrt` and `pow` work only on `Double`.
`power`, in [`Data.Nat`][ref-api-data-nat], works on `Nat`:

```idris
import Data.Nat

kilobyte : Nat
kilobyte = power 2 10
```

```idris
kilobyte -- => 1024
```

## Rounding errors

A `Double` holds about 16 decimal digits, in binary, so most decimal fractions are not exact:

```idris
the Double (0.1 + 0.2) -- => 0.30000000000000004
```

This is the same in every language that uses these numbers.
Do not use `Double` for amounts of money that must be exact: count cents in an `Integer`.

## Fixed-width integers

`Int` holds 64 bits, and there are types with other sizes, such as `Bits8` and `Int32`.
Their values wrap around when they grow too large.
Unless you need this, prefer `Integer`.
The [Bitwise Operations concept][concept-bitwise-operations] covers them.

[concept-bitwise-operations]: https://exercism.org/tracks/idris/concepts/bitwise-operations
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[ref-api-data-nat]: https://idris-lang.github.io/Idris2/base/docs/Data.Nat.html
[ref-api-num]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Num.html
[ref-docs-primitive]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#primitive-types
[wiki-double]: https://en.wikipedia.org/wiki/Double-precision_floating-point_format
