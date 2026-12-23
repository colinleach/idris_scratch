# Instructions

Deep under a castle, you and the scholar Sefa have found an archive.
Every shelf has a label, and every item on it bears an inscription in an old script.
Sefa reads them out one after another, and you write them down.
Some inscriptions are clear, some are so faded that Sefa adds a word of doubt, and some are lost for good.

These types are already defined for you, at the top of the file:

```idris
public export
record Shelf a where
  constructor MkShelf
  label : String
  items : List a

public export
data Reading a = Clear a | Faded a String | Lost
```

`public export` lets the tests use the constructors, as well as the types.
Leave these definitions as they are.

- A `Shelf a` has a label, and a list of items of type `a`.
- A `Reading a` is what Sefa makes of one inscription: a clear value, a faded value with the doubt about it, or nothing.

The last example uses this shelf:

```idris
lenses : Shelf (Reading String)
lenses = MkShelf "IV" [Clear "burning glass", Faded "moon lens" "or noon lens", Lost]
```

## 1. Map over a shelf

Complete the implementation of `Functor` for `Shelf`.
`map` applies the function to every item, and keeps the label.

```idris
map (+ 1) (MkShelf "II" [1, 2, 3]) -- => MkShelf "II" [2, 3, 4]
map show (MkShelf "III" [5, 8]) -- => MkShelf "III" ["5", "8"]
```

## 2. Map over a reading

Complete the implementation of `Functor` for `Reading`.
`map` applies the function to the value of a reading, and keeps the doubt of a faded one.
A lost reading stays lost.

```idris
map (* 2) (Clear 21) -- => Clear 42
map (* 2) (Faded 21 "or 27") -- => Faded 42 "or 27"
```

## 3. Make a fair copy

You note down the texts in a hurry.
The fair copy of a text starts with a capital letter, and ends with a full stop.

Define the function `fairCopy`, of type `Functor f => f String -> f String`.
It takes texts in any functor, and returns the fair copy of every text.
No text is empty.

```idris
fairCopy ["burning glass", "moon lens"] -- => ["Burning glass.", "Moon lens."]
fairCopy (Clear "moon lens") -- => Clear "Moon lens."
```

## 4. Mark the items

Once an item leaves its shelf, nobody knows where it belongs.

Define the function `withShelfMark`, of type `Shelf a -> Shelf (String, a)`.
It takes a shelf, and returns it with every item turned into a pair: the label of the shelf, and the item.

```idris
withShelfMark (MkShelf "II" [7, 9]) -- => MkShelf "II" [("II", 7), ("II", 9)]
```

## 5. Count the runes

The old script has one rune for each character.

Define the function `runeCounts`, of type `Shelf (Reading String) -> Shelf (Reading Nat)`.
It takes a shelf of readings, and returns the shelf with every text replaced by its number of runes.

```idris
runeCounts lenses -- => MkShelf "IV" [Clear 13, Faded 9 "or noon lens", Lost]
```
