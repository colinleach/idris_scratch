# About

`map` applies a function to every element of a list.
It works on other types as well:

```idris
map (* 2) [1, 2, 3] -- => [2, 4, 6]
map (* 2) (Just 5) -- => Just 10
map (* 2) (the (Maybe Integer) Nothing) -- => Nothing
```

A `Maybe` is a little like a list with at most one element.
In each case, `map` changes the values inside, and leaves the structure around them as it was.

## The interface

`map` is the method of the [interface][concept-interfaces] [`Functor`][ref-api-functor]:

```text
interface Functor f where
  map : (a -> b) -> f a -> f b
```

Here `f` does not stand for a type such as `Integer`, but for something that needs another type, such as `List` or `Maybe`.
In `f a` it is applied to one.

These types are functors, among others:

| `f` | `map` changes |
| --- | ------------- |
| `List` | every element |
| `Maybe` | the value in a `Just` |
| `Either e` | the value in a `Right` |
| `Pair a`, for pairs | the second part |
| `SortedMap k` | every value, but not the keys |
| `IO` | the result of an action |

```idris
half : Integer -> Either String Integer
half n = if mod n 2 == 0 then Right (div n 2) else Left "\{show n} is odd"
```

```idris
map show (half 10) -- => Right "5"
map show (half 7) -- => Left "7 is odd"
map show ("answer", 42) -- => ("answer", "42")
```

For [`Either`][concept-either], this is just what is needed: a function is applied to the result, if there is one, and an error is passed on.

## `<$>`

`f <$> x` is another way to write `map f x`:

```idris
not <$> Just True -- => Just False
```

It looks like `$`, for ordinary function application, and means the same thing one level up.

There are relatives.
`<&>` has the value first, `$>` replaces what is inside, and `ignore` replaces it with `()`:

```idris
Just 5 <&> (* 2) -- => Just 10
Just 5 $> "done" -- => Just "done"
ignore (Just 5) -- => Just ()
```

## Implementing `Functor`

Most types that hold values of a parameter can be functors.
[Sets][concept-sets] are an exception, since `map` could make some of their values equal.
Here is an implementation for a tree:

```idris
data Tree a = Leaf | Node (Tree a) a (Tree a)

Functor Tree where
  map f Leaf = Leaf
  map f (Node left x right) = Node (map f left) (f x) (map f right)
```

```idris
map (+ 1) (Node Leaf 1 (Node Leaf 2 Leaf)) -- => Node Leaf 2 (Node Leaf 3 Leaf)
```

The implementation is for `Tree`, and not for `Tree a`.

If the type has several parameters, the last one is mapped, and the others are fixed:

```idris
record Tagged t a where
  constructor MkTagged
  tag : t
  value : a

Functor (Tagged t) where
  map f (MkTagged tag x) = MkTagged tag (f x)
```

The type of `map` leaves little choice: a value of type `b` can only come from applying the function.

## Laws

An implementation should change nothing but the values inside.
Two rules say so:

- `map id x` equals `x`;
- `map g (map f x)` equals `map (g . f) x`.

A `map` that reverses a list, or drops an element, breaks the first one.
The compiler does not check these rules.

## Functors inside functors

One `map` reaches one level deep.
For a list of `Maybe` values, use two:

```idris
map (map (+ 1)) [Just 1, Nothing] -- => [Just 2, Nothing]
```

## Both sides

`Either` and pairs have two parameters.
[`Bifunctor`][ref-api-functor] has functions for both:

```idris
bimap show not (1, True) -- => ("1", False)
mapFst (+ 1) (1, True) -- => (2, True)
```

## What `map` cannot do

The function gets one value at a time, and cannot change the structure.
To combine several `Maybe` values, see the [Applicatives concept][concept-applicatives].
For a function that returns a `Maybe` itself, see the [Monads concept][concept-monads].

[concept-applicatives]: https://exercism.org/tracks/idris/concepts/applicatives
[concept-either]: https://exercism.org/tracks/idris/concepts/either
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[concept-sets]: https://exercism.org/tracks/idris/concepts/sets
[ref-api-functor]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Interfaces.html
