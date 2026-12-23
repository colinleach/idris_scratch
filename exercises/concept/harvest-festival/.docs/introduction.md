# Introduction

## Monoids

Joining strings and merging lists have something in common: they combine two values of a type into one of the same type.
Two interfaces describe this idea.

### `Semigroup` and `Monoid`

`Semigroup` has one method, the operator `<+>`:

```idris
"ab" <+> "cd" -- => "abcd"
[1, 2] <+> [3] -- => [1, 2, 3]
```

Numbers have no `<+>`, since both adding and multiplying would fit.

A `Monoid` is a `Semigroup` that also has a value called `neutral`, which changes nothing when it is combined with another.
For strings it is `""`, and for lists `[]`.

Here are both for a type of your own:

```idris
record Stats where
  constructor MkStats
  count : Nat
  largest : Nat

Semigroup Stats where
  MkStats c l <+> MkStats c' l' = MkStats (c + c') (max l l')

Monoid Stats where
  neutral = MkStats 0 0
```

```idris
MkStats 2 10 <+> MkStats 3 7 -- => MkStats 5 10
MkStats 2 10 <+> neutral -- => MkStats 2 10
```

Beside an operator, patterns such as `MkStats c l` need no parentheses.

The grouping should not matter: `(a <+> b) <+> c` has to equal `a <+> (b <+> c)`.

### Combining a whole list

`concat` combines all the elements, and gives `neutral` for an empty list:

```idris
concat [MkStats 2 10, MkStats 3 7, MkStats 1 12] -- => MkStats 6 12
```

`concatMap` first turns each element into a value of the monoid:

```idris
single : Nat -> Stats
single n = MkStats 1 n
```

```idris
concatMap single [4, 9, 2] -- => MkStats 3 9
```

So you only have to say what one element contributes, and how two results combine.
