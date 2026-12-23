# Introduction

## Functors

`map` applies a function to every element of a list.
It works on other types as well:

```idris
map (* 2) [1, 2, 3] -- => [2, 4, 6]
map (* 2) (Just 5) -- => Just 10
map (* 2) (the (Maybe Integer) Nothing) -- => Nothing
```

In each case, `map` changes the values inside, and leaves the structure around them as it was.
For an `Either`, it changes the value in a `Right`, and leaves a `Left` alone.

`f <$> x` is another way to write `map f x`:

```idris
not <$> Just True -- => Just False
```

### The interface

`map` is the method of the interface `Functor`:

```text
interface Functor f where
  map : (a -> b) -> f a -> f b
```

Here `f` does not stand for a type such as `Integer`, but for something that needs another type, such as `List` or `Maybe`.

You can implement it for your own types that have a parameter:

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

An implementation should change nothing but the values inside.

### Functions for any functor

A function can work for every functor, with `Functor f =>` in its type:

```idris
lengths : Functor f => f String -> f Nat
lengths texts = map length texts
```

```idris
lengths ["tea", "milk"] -- => [3, 4]
lengths (Just "cocoa") -- => Just 5
```

It knows nothing about `f` but that it has `map`.

### Functors inside functors

One `map` reaches one level deep.
For a list of `Maybe` values, use two:

```idris
map (map (+ 1)) [Just 1, Nothing] -- => [Just 2, Nothing]
```
