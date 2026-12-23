# About

Idris is a [*strict*][wiki-strict] language: it works out the arguments of a function before it calls the function.
Haskell does the opposite, and works out a value only when it is needed.

In Idris you can ask for that, too, with the type `Lazy`.

## Seeing the difference

`trace`, from `Debug.Trace`, prints a message when a value is worked out, which makes the order visible:

```idris
import Debug.Trace

double : Integer -> Integer
double n = trace "doubling \{show n}" (n * 2)

strictPick : Bool -> Integer -> Integer
strictPick wanted x = if wanted then x else 0

lazyPick : Bool -> Lazy Integer -> Integer
lazyPick wanted x = if wanted then x else 0
```

```idris
:exec printLn (strictPick False (double 3))
-- => doubling 3
-- => 0
```

`:exec printLn (...)` runs an expression as a program, and prints its value, as the [IO concept][concept-io] explains.

The argument is worked out, although it is not needed.
With a lazy argument, it is not:

```idris
:exec printLn (lazyPick False (double 3)) -- => 0
```

## Delay and force

A `Lazy Integer` is not a number, but a calculation that gives one.

- `Delay` wraps up an expression without working it out.
- `Force` works it out.

You rarely write them, because Idris [inserts them][ref-docs-laziness] where the types ask for it.
Above, `double 3` becomes `Delay (double 3)`, since `lazyPick` expects a `Lazy Integer`, and `x` becomes `Force x`, since the result must be an `Integer`.

The functions `delay` and `force` do the same by hand.

## `&&` is an ordinary function

Most languages need special rules for `&&` and `||`, because they must not always work out the right side.
In Idris, the types say so:

```text
(&&) : Bool -> Lazy Bool -> Bool
(||) : Bool -> Lazy Bool -> Bool
```

`if` is a part of the language, but the prelude also has a function that does the same, `ifThenElse`, of type `Bool -> Lazy a -> Lazy a -> a`.

You can write such functions yourself:

```idris
unless' : Bool -> Lazy a -> Lazy a -> a
unless' condition x y = if condition then y else x

orElse : Maybe a -> Lazy a -> a
orElse (Just x) _ = x
orElse Nothing fallback = fallback
```

```idris
orElse (Just 5) (double 100) -- => 5
```

Many functions in the library have lazy arguments.
Examples are the default of [`fromMaybe`][concept-maybe], and the functions of `either`.

## A lazy value is not remembered

Haskell works out a value at most once, and remembers it.
Idris does not remember: a lazy argument is worked out again each time it is used.

```idris
twice : Lazy Integer -> Integer
twice x = x + x
```

```idris
:exec printLn (twice (double 3))
-- => doubling 3
-- => doubling 3
-- => 12
```

If a value may be used several times, name the result of forcing it:

```idris
twice' : Lazy Integer -> Integer
twice' x =
  let y = force x
  in y + y
```

```idris
:exec printLn (twice' (double 3))
-- => doubling 3
-- => 12
```

## Lazy fields

A constructor of a [recursive type][concept-recursive-types] can have a lazy field.
The value is then built only as far as somebody looks:

```idris
data Scroll : Type where
  End : Scroll
  Line : String -> Lazy Scroll -> Scroll

numbered : Integer -> Scroll
numbered n = Line "line \{show n}" (numbered (n + 1))
```

This is another way of writing a data type, with the full type of each constructor.
In the shorter way, the second constructor would be `Line String (Lazy Scroll)`.

`numbered 1` has no end, but that does no harm, as each step makes only one line, and a delayed rest:

```idris
firstLines : Nat -> Scroll -> List String
firstLines Z _ = []
firstLines _ End = []
firstLines (S k) (Line text rest) = text :: firstLines k rest
```

```idris
firstLines 3 (numbered 1) -- => ["line 1", "line 2", "line 3"]
```

With a strict field, `numbered 1` would run forever.

The pattern `Line text rest` does not work out `rest`.
This happens when it is passed to `firstLines`, which expects a `Scroll`.

Idris does not accept `numbered` as [total][concept-totality], since for `Lazy` it expects an end.
For data that is meant to be endless there is another type, `Inf`, in the [Streams concept][concept-streams].

## `LazyList`

`Data.List.Lazy` has the type `LazyList`, a list whose tail is lazy, with the usual functions such as `map` and `filter`.
It is useful to go through many candidates and stop at the first that fits, without making a list of them all.

[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-recursive-types]: https://exercism.org/tracks/idris/concepts/recursive-types
[concept-streams]: https://exercism.org/tracks/idris/concepts/streams
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[ref-docs-laziness]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#laziness
[wiki-strict]: https://en.wikipedia.org/wiki/Evaluation_strategy#Strict_evaluation
