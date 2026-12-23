# About

## `Ordering`

To sort values, it must be known which of two comes first.
`compare` answers with a value of the type `Ordering`:

```text
data Ordering = LT | EQ | GT
```

```idris
compare 3 5 -- => LT
compare 5 5 -- => EQ
compare "pear" "apple" -- => GT
```

The names stand for "less than", "equal" and "greater than", and describe the first argument.

Matching on an `Ordering` handles all three cases at once:

```idris
hint : Integer -> Integer -> String
hint secret guess =
  case compare guess secret of
    LT => "too low"
    EQ => "correct"
    GT => "too high"
```

```idris
hint 42 50 -- => "too high"
```

## The interface `Ord`

`compare` is a method of the [interface][concept-interfaces] [`Ord`][ref-api-eqord].
Implement it to give your own type an order.
`Ord` builds on `Eq`, so that is needed first:

```idris
data Size = Small | Medium | Large

rank : Size -> Nat
rank Small = 0
rank Medium = 1
rank Large = 2

Eq Size where
  a == b = rank a == rank b

Ord Size where
  compare a b = compare (rank a) (rank b)
```

```idris
Small < Large -- => True
max Medium Small -- => Medium
```

Mapping each value to a number, as `rank` does, saves writing a clause for every combination.
`<`, `>`, `<=`, `>=`, `max` and `min` have default definitions that use `compare`.

`compare` should agree with `==`: it should give `EQ` exactly when `==` gives `True`.
Nothing checks this for you.

Lists, tuples and `Maybe` have an order if their contents do.
Tuples and lists are compared from the left, and `Nothing` comes before every `Just`.

## Sorting

`sort`, from [`Data.List`][ref-api-data-list], sorts by `compare`, from the smallest to the largest:

```idris
import Data.List
```

```idris
sort [3, 1, 2] -- => [1, 2, 3]
sort [Large, Small, Medium] -- => [Small, Medium, Large]
```

For another order, `sortBy` takes a comparison function:

```idris
sortBy (\a, b => compare b a) [3, 1, 2] -- => [3, 2, 1]
```

Exchanging the arguments reverses the order.
`flip compare` does the same.

### Sorting by a key

`comparing` turns a function that finds a key into a comparison function:

```idris
record Player where
  constructor MkPlayer
  name : String
  score : Integer

players : List Player
players = [MkPlayer "Cy" 7, MkPlayer "Ada" 9, MkPlayer "Bo" 7]

names : List Player -> List String
names = map (.name)
```

```idris
names (sortBy (comparing name) players) -- => ["Ada", "Bo", "Cy"]
names (sortBy (flip (comparing score)) players) -- => ["Ada", "Cy", "Bo"]
```

`(.name)` is the function that reads the field `name`.

Sorting is *stable*: elements that compare as equal stay in their original order, as Cy and Bo do in the last line.

### Several keys

`<+>` combines two orderings.
It gives the first one, unless that is `EQ`:

```idris
byScoreThenName : Player -> Player -> Ordering
byScoreThenName a b = compare b.score a.score <+> compare a.name b.name
```

```idris
names (sortBy byScoreThenName players) -- => ["Ada", "Bo", "Cy"]
```

It works on comparison functions too, so `comparing name <+> comparing score` is a comparison function itself.
The [Monoids concept][concept-monoids] shows why.

## The largest of a list

There is no function for this in `Data.List` that accepts an empty list.
A [fold][concept-folds] does it:

```idris
winner : List Player -> Maybe Player
winner [] = Nothing
winner (p :: ps) = Just (foldl better p ps)
  where
    better : Player -> Player -> Player
    better a b = if b.score > a.score then b else a
```

```idris
winner players -- => Just (MkPlayer "Ada" 9)
```

## A name clash

`LT` and `GT` are also the names of something in `Data.Nat`, a module that others import.
If Idris reports an `Ambiguous elaboration` for one of them, write `Prelude.LT` or `Prelude.GT`.

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-monoids]: https://exercism.org/tracks/idris/concepts/monoids
[ref-api-data-list]: https://idris-lang.github.io/Idris2/base/docs/Data.List.html
[ref-api-eqord]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.EqOrd.html
