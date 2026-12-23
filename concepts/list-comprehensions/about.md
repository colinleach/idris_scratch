# About

## Ranges

A *range* is a short way to write a list of evenly spaced values:

```idris
[1..5] -- => [1, 2, 3, 4, 5]
```

Both ends are included.
A second value sets the step:

```idris
[1, 3..9] -- => [1, 3, 5, 7, 9]
[0, 5..12] -- => [0, 5, 10]
```

The list stops before it would pass the end.

Ranges can count down as well, even without a step:

```idris
[5..1] -- => [5, 4, 3, 2, 1]
```

This can surprise you if you calculate the end: `[1..n]` is `[1, 0]` when `n` is `0`, and not an empty list.

Ranges work on `Integer`, `Nat`, `Int` and [`Char`][concept-chars], but not on `Double`:

```idris
['a'..'e'] -- => ['a', 'b', 'c', 'd', 'e']
```

## Comprehensions

A [*list comprehension*][ref-docs-comprehensions] describes a list by how its elements are made.
It looks like the notation for [sets in mathematics][wiki-set-builder], and like the comprehensions of Python:

```idris
squares : List Integer
squares = [n * n | n <- [1..5]]
```

```idris
squares -- => [1, 4, 9, 16, 25]
```

Read it as "all `n * n`, where `n` is drawn from `[1..5]`".
The part with `<-` is called a *generator*.

### Conditions

A `Bool` after a generator decides which values are kept:

```idris
[n | n <- [1..20], mod n 3 == 0] -- => [3, 6, 9, 12, 15, 18]
```

There can be several conditions, and a value must satisfy them all.

### Several generators

With two generators, every value of the first is combined with every value of the second:

```idris
seats : List (String, Integer)
seats = [(row, seat) | row <- ["A", "B"], seat <- [1..3]]
```

```idris
seats -- => [("A", 1), ("A", 2), ("A", 3), ("B", 1), ("B", 2), ("B", 3)]
```

The last generator changes fastest, like the inner one of two nested loops.

A later generator can use the names of an earlier one.
Here, `y` starts at `x`, so that each pair appears only once:

```idris
[(x, y) | x <- [1..6], y <- [x..6], x + y == 7] -- => [(1, 6), (2, 5), (3, 4)]
```

### Local names

`let` gives a name to a value inside a comprehension:

```idris
[area | side <- [1..5], let area = side * side, area > 5] -- => [9, 16, 25]
```

### Patterns

A generator can take values apart with a pattern:

```idris
stock : List (String, Integer)
stock = [("tea", 12), ("coffee", 0), ("cocoa", 3)]

available : List String
available = [name | (name, count) <- stock, count > 0]
```

```idris
available -- => ["tea", "cocoa"]
```

Conditions go after the generators that define the names they use.
Put a condition as early as possible, so that unwanted values are dropped before they are combined with others.

## Comprehension, or `map` and `filter`?

A comprehension with one generator does the work of [`map` and `filter`][concept-higher-order-functions]:

```idris
sumOfEvenSquares : List Integer -> Integer
sumOfEvenSquares ns = sum [n * n | n <- ns, mod n 2 == 0]
```

With an existing function, `map` is usually shorter: `map show ns` rather than `[show n | n <- ns]`.
With several generators, or when both a condition and a calculation are needed, a comprehension is easier to read.

## Other types

Comprehensions are a different way to write `do` notation, so they are not limited to lists.
The [Monads concept][concept-monads] shows the connection.

[concept-chars]: https://exercism.org/tracks/idris/concepts/chars
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[ref-docs-comprehensions]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#list-comprehensions
[wiki-set-builder]: https://en.wikipedia.org/wiki/Set-builder_notation
