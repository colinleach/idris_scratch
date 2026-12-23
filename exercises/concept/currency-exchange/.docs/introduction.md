# Introduction

## Numbers

Idris has several types of number.
Two of them do most of the work: `Integer`, for whole numbers of any size, and `Double`, for numbers with a fractional part.

### Literals

A number with a decimal point, such as `2.5`, is a `Double`.
A whole number, such as `7`, can be either, and the type signature decides:

```idris
crates : Integer
crates = 7

price : Double
price = 7
```

```idris
crates -- => 7
price -- => 7.0
```

Where nothing else decides, `the` says which type you want.
It takes a type and a value, and returns the value:

```idris
the Double 7 -- => 7.0
```

### Arithmetic

`+`, `-` and `*` work on both types, as long as both sides have the same one.
`/` divides one `Double` by another:

```idris
price / 2 -- => 3.5
```

`/` does not work on an `Integer`, and the message calls this `Fractional`:

```idris
half : Integer
half = crates / 2 -- Error: Can't find an implementation for Fractional Integer.
```

For `Integer`, `div` gives the whole part of a division, and `mod` the remainder:

```idris
div 17 5 -- => 3
mod 17 5 -- => 2
```

### Conversion

Numbers never change their type by themselves:

```idris
cost : Double
cost = price * crates -- Error: Mismatch between: Integer and Double.
```

`cast` converts a value to the type that is needed at that place:

```idris
cost : Double
cost = price * cast crates

wholeEuros : Double -> Integer
wholeEuros amount = cast amount
```

```idris
cost -- => 49.0
wholeEuros 3.7 -- => 3
```

Converting a `Double` to an `Integer` cuts off the part after the point.
`floor` and `ceiling` round down and up, and return a `Double`:

```idris
floor 3.7 -- => 3.0
ceiling 3.2 -- => 4.0
```

### `Nat`

You will also meet `Nat`, the type of whole numbers that are never negative.
Its values are written like any other whole number, and `cast` converts them too.
`-` does not work on a `Nat`: use `minus`, which stops at `0`, so `minus 3 7` is `0`.
