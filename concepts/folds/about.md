# About

A [*fold*][wiki-fold] goes through a list, and combines its elements into one value.
In JavaScript it is called `reduce`, as in Python's `functools`.

## `foldl`

Compare these functions with an [accumulator][concept-recursion]:

```idris
sumFrom : Integer -> List Integer -> Integer
sumFrom acc [] = acc
sumFrom acc (x :: xs) = sumFrom (acc + x) xs

joinFrom : String -> List String -> String
joinFrom acc [] = acc
joinFrom acc (s :: ss) = joinFrom (acc ++ s) ss
```

Only the step that combines the accumulator with an element is different.
`foldl` contains the rest:

```idris
sumOf : List Integer -> Integer
sumOf = foldl (+) 0

join : List String -> String
join = foldl (++) ""
```

```idris
sumOf [3, 4, 5] -- => 12
join ["ab", "c", "de"] -- => "abcde"
```

`foldl` takes three arguments:

1. a function that takes the accumulator and an element, and returns the new accumulator;
2. the first value of the accumulator, which is also the result for an empty list;
3. the list.

```text
foldl (+) 0 [3, 4, 5]
((0 + 3) + 4) + 5
```

The accumulator can have a different type from the elements:

```idris
totalLength : List String -> Nat
totalLength = foldl (\acc, word => acc + length word) 0
```

```idris
totalLength ["fig", "kiwi"] -- => 7
```

## Several values at once

To keep track of more than one thing, use a [tuple][concept-tuples] as the accumulator, and select what you need at the end:

```idris
minAndMax : Integer -> List Integer -> (Integer, Integer)
minAndMax first = foldl step (first, first)
  where
    step : (Integer, Integer) -> Integer -> (Integer, Integer)
    step (low, high) n = (min low n, max high n)
```

```idris
minAndMax 5 [3, 9, 4] -- => (3, 9)
```

If the step needs more than a line, a function in a `where`, as here, is clearer than a lambda.

## `foldr`

`foldr` starts at the other end.
Its function takes the element first, and the accumulator second:

```idris
foldr (::) [] [1, 2, 3] -- => [1, 2, 3]
foldr (\n, rest => 2 * n :: rest) [] [1, 2, 3] -- => [2, 4, 6]
```

```text
foldr f z [a, b, c]
f a (f b (f c z))
```

This is the shape of plain recursion: replace each `::` with the function, and `[]` with the first value.
It is a good fit for building a list, since the order is kept.
With `foldl`, the list comes out reversed:

```idris
foldl (\acc, n => n :: acc) [] [1, 2, 3] -- => [3, 2, 1]
```

For an operation such as `+`, both folds give the same result.
For `-` they do not:

```idris
foldl (-) 10 [1, 2, 3] -- => 4
foldr (-) 10 [1, 2, 3] -- => -8
```

The first is `((10 - 1) - 2) - 3`, and the second `1 - (2 - (3 - 10))`.

If either will do, use `foldl`, which needs no extra memory for a long list.
Unlike in Haskell, `foldr` cannot stop early, because Idris works out arguments before a call.

## Ready-made folds

The most common folds have names:

```idris
sum [3, 4, 5] -- => 12
product [3, 4, 5] -- => 60
concat ["ab", "c", "de"] -- => "abcde"
and [True, False] -- => False
or [True, False] -- => True
```

`any`, `all`, `length` and `elem` are folds too.
Use these where they fit: a name says more than a lambda.

## No list, no result

A fold always needs a first value.
Sometimes there is no good one, such as for the longest word in an empty list.
Then use the first element, and return a [`Maybe`][concept-maybe]:

```idris
longest : List String -> Maybe String
longest [] = Nothing
longest (word :: words) = Just (foldl longer word words)
  where
    longer : String -> String -> String
    longer a b = if length b > length a then b else a
```

```idris
longest ["fig", "banana", "kiwi"] -- => Just "banana"
```

## Fold, `map` or recursion?

- To change or select elements, use [`map` and `filter`][concept-higher-order-functions].
- To combine all the elements into one value, use a fold.
- If the function has to stop early, or looks at several elements at a time, write a recursive function.

Folds are not only for lists.
The types of `foldl` and `foldr` mention [`Foldable`][ref-api-foldable], an [interface][concept-interfaces] for everything that holds elements in some order, such as `Maybe` and [vectors][concept-vectors].

[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-foldable]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Interfaces.html#Prelude.Interfaces.Foldable
[wiki-fold]: https://en.wikipedia.org/wiki/Fold_(higher-order_function)
