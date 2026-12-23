# About

Often each step of a calculation needs the result of the step before, and any of them may fail:

```idris
import Data.String

data ReadingError = NotANumber | Negative | TooLarge Integer

readNumber : String -> Either ReadingError Integer
readNumber s =
  case parseInteger s of
    Just n => Right n
    Nothing => Left NotANumber

notNegative : Integer -> Either ReadingError Integer
notNegative n = if n < 0 then Left Negative else Right n

atMost : Integer -> Integer -> Either ReadingError Integer
atMost limit n = if n > limit then Left (TooLarge n) else Right n
```

With pattern matching, each step moves further to the right, and every `Left` has to be passed on by hand.

## `>>=`

The operator `>>=`, pronounced "bind", does that work:

```idris
readScore : String -> Either ReadingError Integer
readScore s = readNumber s >>= notNegative >>= atMost 100
```

```idris
readScore "42" -- => Right 42
readScore "x" -- => Left NotANumber
readScore "250" -- => Left (TooLarge 250)
```

If the left side is a `Right`, its value is passed to the function on the right side.
If it is a `Left`, the function is not called, and the `Left` is the result.

For `Maybe`, it does the same with `Just` and `Nothing`.

Why not `map`?
Because these functions return an `Either` themselves, so `map notNegative (readNumber s)` would be an `Either` inside an `Either`.

## `do` notation

When a later step needs several of the earlier results, [`do` notation][ref-docs-do] is easier to read:

```idris
average : String -> String -> Either ReadingError Double
average first second = do
  x <- readScore first
  y <- readScore second
  let total' = x + y
  pure (cast total' / 2)
```

```idris
average "10" "15" -- => Right 12.5
average "10" "-15" -- => Left Negative
```

- `x <- step` runs the step, and names the value in its `Right`.
- `let` names an ordinary value, without an `in`.
- The last line is the result, which has to be an `Either` too. `pure` makes one from an ordinary value.

The steps must start in the same column.
As soon as one of them gives a `Left`, that is the result, and the rest is skipped.

This is only another way to write `>>=`.
Idris translates `do x <- step; rest` into `step >>= \x => rest`.

A step without `<-` is run for its effect alone, and must return `()`:

```idris
checkedDivide : Integer -> Integer -> Maybe Integer
checkedDivide x y = do
  when (y == 0) Nothing
  pure (div x y)
```

```idris
checkedDivide 17 5 -- => Just 3
checkedDivide 17 0 -- => Nothing
```

`when` runs a step only if its condition is `True`.

### Matching in a step

The left of `<-` can be a pattern.
After `|`, the other cases give a result for the whole block:

```idris
firstTwo : Maybe (List Integer) -> Maybe Integer
firstTwo numbers = do
  (x :: y :: _) <- numbers
    | _ => Nothing
  pure (x + y)
```

```idris
firstTwo (Just [3, 4, 5]) -- => Just 7
firstTwo (Just [3]) -- => Nothing
```

## The interface

A [*monad*][wiki-monad] is a type that implements `Monad`, which builds on [`Applicative`][concept-applicatives]:

```text
interface Applicative m => Monad m where
  (>>=) : m a -> (a -> m b) -> m b
  join  : m (m a) -> m a
```

You need to define only one of the two methods, since each has a default that uses the other.
`join` removes one level: `join (Just (Just 3))` is `Just 3`.

```idris
data Answer a = Known a | Unknown

Functor Answer where
  map f (Known x) = Known (f x)
  map _ Unknown = Unknown

Applicative Answer where
  pure = Known
  Known f <*> Known x = Known (f x)
  _ <*> _ = Unknown

Monad Answer where
  Known x >>= f = f x
  Unknown >>= _ = Unknown
```

`do` notation now works for `Answer` as well.

## What "and then" means

`>>=` means "and then", and each monad has its own idea of it:

| Monad | Between two steps |
| ----- | ----------------- |
| `Maybe` | stop at the first `Nothing` |
| `Either e` | stop at the first `Left` |
| `List` | go on with every element |
| `State s` | pass on a [state][concept-state] |
| `IO` | carry out one [action][concept-io] after the other |

For lists, a `do` block does the same as a [comprehension][concept-list-comprehensions]:

```idris
pairs : List (Integer, Char)
pairs = do
  n <- [1, 2]
  c <- ['a', 'b']
  pure (n, c)
```

```idris
pairs -- => [(1, 'a'), (1, 'b'), (2, 'a'), (2, 'b')]
```

## `!`

`!` runs a step in the middle of an expression:

```idris
addScores : String -> String -> Either ReadingError Integer
addScores first second = pure (!(readScore first) + !(readScore second))
```

```idris
addScores "3" "4" -- => Right 7
```

It saves naming a value that is used once.
The steps are run from left to right, before the expression around them.

## Laws

An implementation should follow these rules, so that `do` blocks behave as they look:

- `pure x >>= f` equals `f x`;
- `m >>= pure` equals `m`;
- `(m >>= f) >>= g` equals `m >>= (\x => f x >>= g)`.

## The simplest tool that works

- One value inside: [`map`][concept-functors].
- Several values that do not depend on each other: `<*>`.
- Steps that depend on earlier results: `>>=` or `do`.
- Steps that need the abilities of two monads at once, such as state and errors: [monad transformers][concept-monad-transformers].

[concept-applicatives]: https://exercism.org/tracks/idris/concepts/applicatives
[concept-functors]: https://exercism.org/tracks/idris/concepts/functors
[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-list-comprehensions]: https://exercism.org/tracks/idris/concepts/list-comprehensions
[concept-monad-transformers]: https://exercism.org/tracks/idris/concepts/monad-transformers
[concept-state]: https://exercism.org/tracks/idris/concepts/state
[ref-docs-do]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html#monads-and-do-notation
[wiki-monad]: https://en.wikipedia.org/wiki/Monad_(functional_programming)
