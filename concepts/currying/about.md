# About

## Every function takes one argument

The type of a function with two parameters has two arrows:

```idris
add : Integer -> Integer -> Integer
add x y = x + y
```

The arrow groups to the right, so this is the same type as `Integer -> (Integer -> Integer)`.
In other words, `add` takes one `Integer`, and returns a function that takes the second.

This is called [*currying*][wiki-currying], after the logician Haskell Curry.
`add 3 4` means `(add 3) 4`: first `add 3` gives a function, which is then applied to `4`.

## Partial application

So a function can be called with fewer arguments than it has parameters, and the result is a new function:

```idris
addTen : Integer -> Integer
addTen = add 10
```

```idris
addTen 5 -- => 15
```

There is no parameter on the left of the `=`, because the right-hand side is already a function.

This is most useful with [higher-order functions][concept-higher-order-functions]:

```idris
map (add 10) [1, 2, 3] -- => [11, 12, 13]
map (max 0) [-5, 3] -- => [0, 3]
```

An operator section, such as `(+ 10)`, is a partial application too.

## The order of parameters

Partial application fixes the *first* parameters.
So put those first that stay the same for many calls, such as settings, and put last the data that the function works on.
`map`, `filter` and `isPrefixOf` follow this order:

```idris
import Data.String

isComment : String -> Bool
isComment = isPrefixOf "--"
```

```idris
isComment "-- a note" -- => True
```

If the order does not suit you, `flip` exchanges the first two arguments:

```idris
flip div 2 10 -- => 5
```

A lambda is often easier to read than `flip`.

## Functions that return functions

A function can also return a function explicitly:

```idris
scaleBy : Double -> (Double -> Double)
scaleBy factor = \x => factor * x

shift : Integer -> Integer -> (Integer, Integer) -> (Integer, Integer)
shift dx dy (x, y) = (x + dx, y + dy)
```

```idris
scaleBy 2 1.5 -- => 3.0
shift 1 2 (10, 10) -- => (11, 12)
```

The two styles mean the same: `scaleBy factor x = factor * x` has the same type as `scaleBy` here.
`shift 1 2` is a function on points, which can be kept, passed on and combined:

```idris
twice : ((Integer, Integer) -> (Integer, Integer)) -> (Integer, Integer) -> (Integer, Integer)
twice move = \point => move (move point)
```

```idris
twice (shift 1 2) (10, 10) -- => (12, 14)
```

The parentheses around the first type are necessary, since `twice` takes a function.
Those around a function type at the end are not.

## When an argument is missing

Because of partial application, a missing argument is not an error by itself.
Instead, you get a type error at the place where the result is used:

```idris
five : Integer
five = add 2 -- Error: Mismatch between: Integer -> Integer and Integer.
```

If a message mentions an arrow where you expected a value, count the arguments.

## Pairs instead

A function that takes a [pair][concept-tuples] has one parameter, and cannot be applied partially.
`uncurry` turns a function of two arguments into a function on pairs, and `curry` does the opposite:

```idris
uncurry add (3, 4) -- => 7
curry fst 3 4 -- => 3
map (uncurry add) [(1, 2), (3, 4)] -- => [3, 7]
```

[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[wiki-currying]: https://en.wikipedia.org/wiki/Currying
