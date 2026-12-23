# About

`map` applies a function to *one* value inside a `Maybe`.
But what if a function needs two values, and either may be missing?

```idris
import Data.String

readNumber : String -> Maybe Integer
readNumber = parseInteger
```

## `<*>`

```idris
(+) <$> readNumber "3" <*> readNumber "4" -- => Just 7
(+) <$> readNumber "3" <*> readNumber "x" -- => Nothing
```

Compare this with the ordinary call, `(+) 3 4`: `<$>` goes after the function, and `<*>` between the arguments.
If every argument is there, the function is applied.
If one is missing, so is the result.

It works in steps.
`(+) <$> Just 3` is `Just (3 +)`, a function inside a `Maybe`.
`<*>` applies it to the value in the next `Maybe`.
This relies on [currying][concept-currying], and any number of arguments can follow.

A constructor is a function too, so this is a good way to build a record from parts that may be missing:

```idris
record Point where
  constructor MkPoint
  x : Integer
  y : Integer

readPoint : String -> String -> Maybe Point
readPoint x y = MkPoint <$> readNumber x <*> readNumber y
```

```idris
readPoint "3" "4" -- => Just (MkPoint 3 4)
```

## The interface

[`Applicative`][ref-docs-applicative] builds on [`Functor`][concept-functors]:

```text
interface Functor f => Applicative f where
  pure  : a -> f a
  (<*>) : f (a -> b) -> f a -> f b
```

`pure` puts an ordinary value inside, with nothing special about it:

```idris
the (Maybe Integer) (pure 5) -- => Just 5
the (List Integer) (pure 5) -- => [5]
MkPoint <$> readNumber "3" <*> pure 0 -- => Just (MkPoint 3 0)
```

For `Either`, `<*>` gives the first `Left`, if there is one.
For lists, it combines every function with every value:

```idris
(,) <$> [1, 2] <*> ['a', 'b'] -- => [(1, 'a'), (1, 'b'), (2, 'a'), (2, 'b')]
```

## Collecting every error

`Either` stops at the first error.
A form on a website should rather report all the mistakes at once.
A type of your own can do that:

```idris
data Validated a = Valid a | Invalid (List String)

Functor Validated where
  map f (Valid x) = Valid (f x)
  map _ (Invalid errors) = Invalid errors

Applicative Validated where
  pure = Valid
  Valid f <*> Valid x = Valid (f x)
  Valid _ <*> Invalid errors = Invalid errors
  Invalid errors <*> Valid _ = Invalid errors
  Invalid errors <*> Invalid more = Invalid (errors ++ more)

checkName : String -> Validated String
checkName name = if name == "" then Invalid ["no name"] else Valid name

checkAge : Integer -> Validated Integer
checkAge age = if age < 0 then Invalid ["negative age"] else Valid age

checkPerson : String -> Integer -> Validated (String, Integer)
checkPerson name age = (,) <$> checkName name <*> checkAge age
```

```idris
checkPerson "Ada" 36 -- => Valid ("Ada", 36)
checkPerson "" (-1) -- => Invalid ["no name", "negative age"]
```

Only the last clause of `<*>` differs from `Either`.
It uses that lists can be joined; with `<+>`, any [semigroup][concept-monoids] would do for the errors.
`Data.Validated`, in `contrib`, has such a type ready to use.

## `traverse`

`traverse` applies a function that may fail to every element of a list.
The result is a list only if every element succeeds:

```idris
traverse readNumber ["1", "2", "3"] -- => Just [1, 2, 3]
traverse readNumber ["1", "x", "3"] -- => Nothing
```

Compare this with `map`, which would give a list of `Maybe` values.
`sequence` turns such a list inside out:

```idris
map readNumber ["1", "x"] -- => [Just 1, Nothing]
sequence [Just 1, Just 2] -- => Just [1, 2]
```

`traverse` works with every applicative, so with `Validated` it collects all the errors in a list:

```idris
traverse checkAge [5, -2, -3] -- => Invalid ["negative age", "negative age"]
```

## Other operators

`<*` and `*>` need both sides to succeed, but keep only one of the values, the one that the arrow points to:

```idris
Just 3 <* Just 4 -- => Just 3
Just 3 *> Just 4 -- => Just 4
```

`<|>`, from the interface `Alternative`, takes the first that succeeds:

```idris
readNumber "x" <|> readNumber "4" -- => Just 4
```

### Idiom brackets

[Idiom brackets][ref-docs-idiom] are special syntax for `<$>` and `<*>`:

```idris
[| MkPoint (readNumber "3") (readNumber "4") |] -- => Just (MkPoint 3 4)
[| readNumber "3" + readNumber "4" |] -- => Just 7
```

They look like an ordinary call between `[|` and `|]`.

## Laws

An implementation should add nothing of its own.
For example, `pure f <*> x` has to equal `map f x`, and `pure` must not change the structure of what follows.

## Applicative or monad?

With `<*>`, all the arguments are worked out independently of each other.
If a later step needs the *result* of an earlier one, use a [monad][concept-monads].

[concept-currying]: https://exercism.org/tracks/idris/concepts/currying
[concept-functors]: https://exercism.org/tracks/idris/concepts/functors
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[concept-monoids]: https://exercism.org/tracks/idris/concepts/monoids
[ref-docs-applicative]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html#functors-and-applicatives
[ref-docs-idiom]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html#idiom-brackets
