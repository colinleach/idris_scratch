# Introduction

## Applicatives

`map` applies a function to *one* value inside a `Maybe`.
But what if a function needs two values, and either may be missing?

```idris
half : Integer -> Maybe Integer
half n = if mod n 2 == 0 then Just (div n 2) else Nothing
```

### `<*>`

```idris
(+) <$> half 6 <*> half 8 -- => Just 7
(+) <$> half 6 <*> half 7 -- => Nothing
```

Compare this with the ordinary call, `(+) 3 4`: `<$>` goes after the function, and `<*>` between the arguments.
If every argument is there, the function is applied.
If one is missing, so is the result.

The function is often a constructor:

```idris
record Point where
  constructor MkPoint
  x : Integer
  y : Integer
```

```idris
MkPoint <$> half 6 <*> half 8 -- => Just (MkPoint 3 4)
```

### The interface

`<*>` is a method of the interface `Applicative`, which builds on `Functor`:

```text
interface Functor f => Applicative f where
  pure  : a -> f a
  (<*>) : f (a -> b) -> f a -> f b
```

`pure` puts an ordinary value inside.
For `Maybe`, it is `Just`.

The first argument of `<*>` is a function that is itself inside the structure, such as a `Maybe (a -> b)`.
The first example shows where it comes from.
`half 6` is `Just 3`, so `(+) <$> half 6` is `Just (3 +)`: a function that still needs one number, inside a `Just`.
Then `<*>` applies that function to the `4` in `Just 4`.

An implementation needs a clause for every combination of the two arguments.
This is what `<*>` does for a type like `Maybe`, with other names:

```idris
data Answer a = Known a | Unknown

Functor Answer where
  map f (Known x) = Known (f x)
  map _ Unknown = Unknown

Applicative Answer where
  pure = Known
  Known f <*> Known x = Known (f x)
  Known _ <*> Unknown = Unknown
  Unknown <*> _ = Unknown
```

```idris
(*) <$> Known 6 <*> Known 7 -- => Known 42
```

If the type holds an error, as `Either` does, you can decide what happens when both sides have one.

### `traverse`

`traverse` applies a function that may fail to every element of a list.
The result is a list only if every element succeeds:

```idris
traverse half [2, 4, 6] -- => Just [1, 2, 3]
traverse half [2, 5, 6] -- => Nothing
```

It works with every applicative, including your own.
