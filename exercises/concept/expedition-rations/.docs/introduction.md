# Introduction

## Local Definitions

A calculation is easier to read when its steps have names.
Idris has two ways to name something inside a function.

### `let`

`let ... in` defines names for use in the expression after the `in`:

```idris
framedArea : Integer -> Integer -> Integer -> Integer
framedArea width height border =
  let
    outerWidth = width + 2 * border
    outerHeight = height + 2 * border
  in outerWidth * outerHeight
```

```idris
framedArea 3 4 1 -- => 30
```

Names in a `let` need no type signature.
Each definition can use the ones above it.
They must all start in the same column, since Idris uses the indentation to see where the group ends.

### `where`

`where` comes after the expression that uses its definitions.
They look like those at the top level of a file, with type signatures:

```idris
deliveryCost : Integer -> Integer -> Integer
deliveryCost pricePerKilo distance = cost 5 + cost 12
  where
    startFee : Integer
    startFee = 3

    cost : Integer -> Integer
    cost kilos = startFee + kilos * pricePerKilo + distance
```

```idris
deliveryCost 2 10 -- => 60
```

This is the price for two parcels, of 5 and 12 kilos.
Definitions in a `where` can use the parameters of the function above it, as `cost` does here.

Names from a `let` or a `where` do not exist outside the function.
