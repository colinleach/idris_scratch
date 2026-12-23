# Instructions

You have started to collect Blorkemon cards again, as you did when you were a child, and you want your friends to join you.

Having a card twice is not interesting when the goal is to get all of them, so a collection is a set of strings, `SortedSet String`.

The examples below use these two collections:

```idris
mine : SortedSet String
mine = fromList ["Newthree", "Phiery", "Scientuna"]

theirs : SortedSet String
theirs = fromList ["Garilord", "Scientuna"]
```

They use `Prelude.toList` to show the cards in a collection.

## 1. Start a collection

You find an old stash of cards at a flea market.

Define the function `newCollection`, of type `List String -> SortedSet String`.
It takes a list of cards, which can have duplicates, and returns a collection with these cards.

```idris
Prelude.toList (newCollection ["Scientuna", "Newthree", "Newthree"]) -- => ["Newthree", "Scientuna"]
```

## 2. Grow the collection

Define the function `addCard`, of type `String -> SortedSet String -> (Bool, SortedSet String)`.
It takes a card and a collection, and returns a pair:

- `True` if the card is new, or `False` if it was in the collection already;
- the collection with the card.

```idris
fst (addCard "Garilord" mine) -- => True
Prelude.toList (snd (addCard "Garilord" mine)) -- => ["Garilord", "Newthree", "Phiery", "Scientuna"]
```

## 3. Start trading

Not every trade is a good one.
You cannot give away a card that you do not have, and you should not trade for one that you have already.

Define the function `tradeCard`, of type `String -> String -> SortedSet String -> Maybe (SortedSet String)`.
It takes the card that you give away, the card that you get, and your collection.
If the trade is a good one, it returns the collection after the trade, and otherwise `Nothing`.

```idris
tradeCard "Phiery" "Garilord" mine == Just (fromList ["Garilord", "Newthree", "Scientuna"]) -- => True
tradeCard "Phiery" "Scientuna" mine == Nothing -- => True
```

The second trade is not a good one, since `"Scientuna"` is in the collection already.

## 4. Count the cards that they do not have

Time to feel good about your collection.

Define the function `extraCards`, of type `SortedSet String -> SortedSet String -> Nat`.
It takes your collection and that of a friend, and returns how many of your cards your friend does not have.

```idris
extraCards mine theirs -- => 2
```

## 5. Find the cards that everybody has

You and your friends wonder which cards are so common that all of you have them.

Define the function `boringCards`, of type `SortedSet String -> List (SortedSet String) -> List String`.
It takes your collection and a list with those of your friends, and returns the cards that are in every collection, in alphabetical order.

```idris
boringCards mine [theirs] -- => ["Scientuna"]
```

## 6. Count all the cards

Define the function `totalCards`, of type `List (SortedSet String) -> Nat`.
It takes a list of collections, and returns how many different cards there are in all of them together.

```idris
totalCards [mine, theirs] -- => 4
```

## 7. Split off the shiny cards

Your nephew is coming to visit, and children like shiny things.
The names of shiny cards start with the word `Shiny` and a space.

Define the function `splitShinyCards`, of type `SortedSet String -> (List String, List String)`.
It takes a collection, and returns a pair of lists: the shiny cards and the others, both in alphabetical order.

```idris
splitShinyCards (fromList ["Shiny Phiery", "Scientuna", "Newthree"]) -- => (["Shiny Phiery"], ["Newthree", "Scientuna"])
```
