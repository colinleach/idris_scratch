# About

A *map* stores values under keys, so that each value can be found quickly by its key.
It is called a *dictionary* in Python, and an *object* or `Map` in JavaScript.

The type is `SortedMap key value`, from the module [`Data.SortedMap`][ref-api-sortedmap]:

```idris
import Data.SortedMap

prices : SortedMap String Integer
prices = fromList [("tea", 3), ("coffee", 4), ("cocoa", 5)]
```

`fromList` takes a list of pairs, each with a key and its value.
If a key appears twice, the last one counts.

All keys have one type, and all values too.
The keys must have an order, which numbers, strings and characters do.
For a type of your own, implement [`Ord`][concept-ordering].

## Looking things up

```idris
lookup "tea" prices -- => Just 3
lookup "milk" prices -- => Nothing
```

The key may not be there, so the result is a [`Maybe`][concept-maybe].

## Turning a map into a list

```idris
keys prices -- => ["cocoa", "coffee", "tea"]
values prices -- => [5, 4, 3]
kvList prices -- => [("cocoa", 5), ("coffee", 4), ("tea", 3)]
```

The results are in the order of the keys, and not in the order in which they were added.

`SortedMap.toList` does the same as `kvList`.
Without the name of the module it is ambiguous, because there is a `toList` in the prelude too.

A map itself does not look good at the REPL, which shows how it is built inside.
Use `show`, or one of the functions above:

```idris
show prices -- => "fromList [(\"cocoa\", 5), (\"coffee\", 4), (\"tea\", 3)]"
```

## Changing a map

A map never changes.
Each of these functions returns a new one, which shares most of its parts with the old:

```idris
kvList (insert "milk" 2 prices) -- => [("cocoa", 5), ("coffee", 4), ("milk", 2), ("tea", 3)]
kvList (insert "tea" 9 prices) -- => [("cocoa", 5), ("coffee", 4), ("tea", 9)]
kvList (delete "tea" prices) -- => [("cocoa", 5), ("coffee", 4)]
kvList (delete "milk" prices) -- => [("cocoa", 5), ("coffee", 4), ("tea", 3)]
```

- `insert` replaces the value if the key is already there.
- `delete` does nothing if it is not.

The map comes last, so these functions fit into a [pipeline][concept-function-composition]:

```idris
winterPrices : SortedMap String Integer
winterPrices =
  prices
    |> insert "mulled wine" 6
    |> delete "coffee"
```

### Changing one value

`updateExisting` applies a function to the value for a key, if there is one:

```idris
kvList (updateExisting (+ 1) "tea" prices) -- => [("cocoa", 5), ("coffee", 4), ("tea", 4)]
```

`insertWith` combines a new value with the old one, or just inserts it if there is none.
This is ideal for counting:

```idris
countWords : List String -> SortedMap String Integer
countWords = foldl (\counts, word => insertWith (+) word 1 counts) empty
```

```idris
kvList (countWords ["a", "b", "a"]) -- => [("a", 2), ("b", 1)]
```

`empty` is the map with nothing in it.

`update` is the most general.
Its function takes and returns a `Maybe`, so that it can add, change and remove:

```idris
sellOne : Maybe Integer -> Maybe Integer
sellOne (Just n) = if n > 1 then Just (n - 1) else Nothing
sellOne Nothing = Nothing
```

```idris
kvList (update sellOne "tea" (fromList [("tea", 1), ("milk", 5)])) -- => [("milk", 5)]
```

### Changing all the values

`map` applies a function to every value.
[Folds][concept-folds] work on the values too:

```idris
kvList (map (* 2) prices) -- => [("cocoa", 10), ("coffee", 8), ("tea", 6)]
sum prices -- => 12
```

To select entries, go through a list:

```idris
affordable : Integer -> SortedMap String Integer -> SortedMap String Integer
affordable limit = fromList . filter (\(_, price) => price <= limit) . kvList
```

```idris
keys (affordable 4 prices) -- => ["coffee", "tea"]
```

## Combining two maps

`mergeWith` combines the values of keys that are in both:

```idris
kvList (mergeWith (+) prices (fromList [("tea", 1), ("milk", 2)])) -- => [("cocoa", 5), ("coffee", 4), ("milk", 2), ("tea", 4)]
```

`mergeLeft` keeps the value of the first map instead.

## Map or list?

Finding a key in a map takes a few steps, even among thousands, because the map is a balanced tree.
In a list of pairs, every pair may have to be looked at.
For a handful of fixed keys, a [record][concept-records] is better still: the compiler knows that every key is there.
If only the keys matter, and not the values, use a [set][concept-sets].

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-function-composition]: https://exercism.org/tracks/idris/concepts/function-composition
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-ordering]: https://exercism.org/tracks/idris/concepts/ordering
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[concept-sets]: https://exercism.org/tracks/idris/concepts/sets
[ref-api-sortedmap]: https://idris-lang.github.io/Idris2/base/docs/Data.SortedMap.html
