# About

A calculation is easier to read when its steps have names.
Idris has two ways to name something inside a function, `let` and `where`.

## `let`

[`let ... in`][ref-docs-let] defines names for use in the expression after the `in`:

```idris
framedArea : Integer -> Integer -> Integer -> Integer
framedArea width height border =
  let outerWidth = width + 2 * border
      outerHeight = height + 2 * border
  in outerWidth * outerHeight
```

```idris
framedArea 3 4 1 -- => 30
```

The names exist only there, so other functions can use the same names for something else.
The whole of `let ... in ...` is an expression, whose value is the part after the `in`.

Each definition can use the ones above it, but not the ones below.

Idris works out the type of each name from its value and from the way it is used.
You can add a type, as part of the definition, where it helps the reader:

```idris
halfPrice : Integer -> Double
halfPrice price =
  let exact : Double = cast price
  in exact / 2
```

## `where`

[`where`][ref-docs-where] comes after the expression that uses its definitions:

```idris
parkingFee : Integer -> Integer
parkingFee hours = min dailyLimit (startFee + hours * hourlyRate)
  where
    startFee : Integer
    startFee = 2

    hourlyRate : Integer
    hourlyRate = 3

    dailyLimit : Integer
    dailyLimit = 25
```

```idris
parkingFee 4 -- => 14
parkingFee 12 -- => 25
```

Definitions in a `where` look like those at the top level of a file.
Give each one a type signature, as you do there: Idris can work out only some of the types by itself.
Only the function above the `where` can use them.

They can be functions too, and can use the parameters of the outer function:

```idris
deliveryCost : Integer -> Integer -> Integer
deliveryCost pricePerKilo distance = cost 5 + cost 12
  where
    cost : Integer -> Integer
    cost kilos = kilos * pricePerKilo + distance
```

```idris
deliveryCost 2 10 -- => 54
```

`cost` needs only one argument, since `pricePerKilo` and `distance` are the same for the whole call.

## Choosing between them

- Use `let` for values, especially when each step builds on the one before.
- Use `where` for functions, and for details that the reader can look up after the main idea.
- Use neither for something that other functions need: define it at the top level.

`let` can define functions too, in the same form as at the top level, but `where` is more usual.

## Indentation

Idris uses indentation to see where a group of definitions ends, as Python does for blocks.
All the definitions in one `let` or one `where` must start in the same column.

This is the most common mistake:

```text
sumOfSquares : Integer -> Integer -> Integer
sumOfSquares x y =
  let xx = x * x
    yy = y * y
  in xx + yy
```

`yy` does not start below `xx`, so Idris reports `Error: Expected 'in'` there.
Starting a new line after `let` makes the columns easy to keep:

```idris
sumOfSquares : Integer -> Integer -> Integer
sumOfSquares x y =
  let
    xx = x * x
    yy = y * y
  in xx + yy
```

The lines that belong to a definition must be indented further than the start of that definition.
Indent with spaces, and not with tabs.

## Shadowing

A local name can be the same as one outside, and hides it.
This is called [*shadowing*][wiki-shadowing].
It does not change the outer value:

```idris
price : Integer
price = 100

discounted : Integer
discounted = let price = 80 in price * 2
```

```idris
discounted -- => 160
price -- => 100
```

This is not assignment either.
`let count = count + 1 in ...` makes a new name, whose value is one more than the old `count`.
Different names are usually clearer.

[ref-docs-let]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#let-bindings
[ref-docs-where]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#where-clauses
[wiki-shadowing]: https://en.wikipedia.org/wiki/Variable_shadowing
