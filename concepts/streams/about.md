# About

A [`Stream`][ref-api-stream] is a list without an end:

```text
data Stream : Type -> Type where
  (::) : a -> Inf (Stream a) -> Stream a
```

There is no constructor for an empty stream.
`Inf` works like [`Lazy`][concept-laziness], so the rest is worked out only when it is needed, but it also tells Idris that the data is meant to go on forever.

## Making streams

```idris
countFrom : Integer -> Stream Integer
countFrom n = n :: countFrom (n + 1)
```

`take` turns the first elements into a list:

```idris
take 5 (countFrom 1) -- => [1, 2, 3, 4, 5]
```

There are functions for the common cases in the module [`Data.Stream`][ref-api-data-stream]:

```idris
import Data.Stream
```

```idris
take 4 (iterate (* 2) 1) -- => [1, 2, 4, 8]
take 3 (repeat "x") -- => ["x", "x", "x"]
take 5 (cycle [1, 2]) -- => [1, 2, 1, 2, 1]
take 3 [1..] -- => [1, 2, 3]
take 3 [1, 3..] -- => [1, 3, 5]
```

`iterate f x` starts with `x`, and applies `f` again and again.

A function with more arguments can carry along whatever the next element depends on:

```idris
factorials : Integer -> Integer -> Stream Integer
factorials n product = product :: factorials (n + 1) (product * n)
```

```idris
take 7 (factorials 1 1) -- => [1, 1, 2, 6, 24, 120, 720]
```

## Using streams

A stream always has a first element, so `head` and `tail` always work.
For a list, they need a proof that it is not empty.

```idris
head (countFrom 5) -- => 5
take 2 (tail (countFrom 5)) -- => [6, 7]
take 3 (map (* 10) (countFrom 1)) -- => [10, 20, 30]
```

`takeBefore` and `takeUntil` stop at the first element that fits a condition.
The second one includes that element:

```idris
takeBefore (> 20) (iterate (* 2) 1) -- => [1, 2, 4, 8, 16]
takeUntil (> 20) (iterate (* 2) 1) -- => [1, 2, 4, 8, 16, 32]
```

If no element fits, they never finish.

`Data.Stream` has more functions:

```idris
index 10 (factorials 1 1) -- => 3628800
take 3 (drop 100 (countFrom 1)) -- => [101, 102, 103]
take 3 (zipWith (+) (countFrom 1) (repeat 10)) -- => [11, 12, 13]
take 4 (scanl (+) 0 (countFrom 1)) -- => [0, 1, 3, 6]
take 4 (unfoldr (\n => (n * n, n + 1)) 1) -- => [1, 4, 9, 16]
```

- `index` counts from `0`.
- `scanl` gives all the steps of a `foldl`.
- `unfoldr` takes a function from a state to a pair, with an element and the next state.

`foldl` itself does not work on a stream, as there would never be a result.

## Total, but without an end

A [total][concept-totality] function on lists must reach an end.
A function that makes a stream never does, but Idris accepts it as total all the same:

```idris
total
evens : Integer -> Stream Integer
evens n = n :: evens (n + 2)
```

The rule for infinite data is different.
The function has to be [*productive*][wiki-corecursion]: it must always give the next element after a finite time.
Idris checks that the recursive call is directly inside a constructor, here `::`.
This kind of recursion, which builds data rather than taking it apart, is called *corecursion*.

A filter on a stream is not productive.
If no further element fits, it searches forever:

```idris
total
select : (a -> Bool) -> Stream a -> Stream a
select p (x :: xs) = if p x then x :: select p xs else select p xs -- Error: select is not total
```

This is why the library has no `filter` for streams.

## Other endless data

`Inf` can be used in types of your own.
A server or a game that runs until somebody stops it can be described by such a type, and still be checked for being productive.

[concept-laziness]: https://exercism.org/tracks/idris/concepts/laziness
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[ref-api-data-stream]: https://idris-lang.github.io/Idris2/base/docs/Data.Stream.html
[ref-api-stream]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Types.html
[wiki-corecursion]: https://en.wikipedia.org/wiki/Corecursion
