# About

Adding numbers, joining strings and merging lists have something in common: they combine two values of a type into one of the same type.
Two [interfaces][concept-interfaces] describe this idea.

## `Semigroup`

`Semigroup` has one method, the operator `<+>`:

```idris
"ab" <+> "cd" -- => "abcd"
[1, 2] <+> [3] -- => [1, 2, 3]
```

For strings and lists, it does the same as `++`.

Here is an implementation for a type of your own:

```idris
record Stats where
  constructor MkStats
  count : Nat
  largest : Nat

Semigroup Stats where
  MkStats c l <+> MkStats c' l' = MkStats (c + c') (max l l')
```

```idris
MkStats 2 10 <+> MkStats 3 7 -- => MkStats 5 10
```

## `Monoid`

A [`Monoid`][wiki-monoid] is a `Semigroup` that also has a *neutral* value, which changes nothing when it is combined with another:

```idris
Monoid Stats where
  neutral = MkStats 0 0
```

```idris
MkStats 2 10 <+> neutral -- => MkStats 2 10
the String neutral -- => ""
```

Not every `Semigroup` has a neutral value.
"The larger of two integers" has none, for example, since there is no smallest `Integer`.

## Combining a whole list

`concat` combines all the elements, starting with `neutral`, so that it has an answer for an empty list too:

```idris
concat ["a", "b", "c"] -- => "abc"
concat [MkStats 2 10, MkStats 3 7, MkStats 1 12] -- => MkStats 6 12
concat (the (List Stats) []) -- => MkStats 0 0
```

`concatMap` first turns each element into a value of the monoid:

```idris
single : Nat -> Stats
single n = MkStats 1 n
```

```idris
concatMap single [4, 9, 2] -- => MkStats 3 9
```

This is a common pattern: say what one element contributes, and how two results combine.
The rest comes for free, without a [fold][concept-folds] of your own.
`foldMap` is another name for it.

## Laws

Every implementation should follow these rules:

- `(a <+> b) <+> c` equals `a <+> (b <+> c)`: the grouping does not matter;
- `neutral <+> a` equals `a`, and so does `a <+> neutral`.

The compiler does not check them, but other functions rely on them.
`-` does not follow the first rule, so subtraction is not a semigroup.

The *order* may matter: `"ab" <+> "cd"` is not `"cd" <+> "ab"`.

## Several monoids for one type

Numbers can be combined by adding or by multiplying, and both are monoids.
A type can have only one ordinary implementation, so for numbers and `Bool` the library has [*named* ones][ref-docs-named], which you pass with `@{ }`:

```idris
(<+>) @{Additive} 3 4 -- => 7
(<+>) @{Multiplicative} 3 4 -- => 12
concat @{Additive} [1, 2, 3] -- => 6
```

For `Bool` they are called `Any` and `All`.
In practice, `sum`, `product`, `any` and `all` are easier.

## Implementations in the library

| Type | `<+>` | `neutral` |
| ---- | ----- | --------- |
| `String` | joins | `""` |
| `List a` | joins | `[]` |
| `Ordering` | the first, unless it is `EQ` | `EQ` |
| `Maybe a` | the first `Just` | `Nothing` |
| `(a, b)` | combines each part | both neutral |
| `a -> b` | combines the results | a function that returns `neutral` |

```idris
("a", [1]) <+> ("b", [2]) -- => ("ab", [1, 2])
Just "a" <+> Just "b" -- => Just "a"
```

The one for `Maybe` differs from Haskell's, which would combine the two strings.

The last row explains why `<+>` can join two comparison functions, as in the [Ordering concept][concept-ordering].

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-ordering]: https://exercism.org/tracks/idris/concepts/ordering
[ref-docs-named]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html#named-implementations
[wiki-monoid]: https://en.wikipedia.org/wiki/Monoid
