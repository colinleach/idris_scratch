module GottaSnatchEmAll

import Data.SortedSet
import Data.String

export
newCollection : List String -> SortedSet String
newCollection cards = fromList cards

export
addCard : String -> SortedSet String -> (Bool, SortedSet String)
addCard card collection = (not (contains card collection), insert card collection)

export
tradeCard : String -> String -> SortedSet String -> Maybe (SortedSet String)
tradeCard mine theirs collection =
  if contains mine collection && not (contains theirs collection)
    then Just (insert theirs (delete mine collection))
    else Nothing

size : SortedSet String -> Nat
size collection = length (Prelude.toList collection)

export
extraCards : SortedSet String -> SortedSet String -> Nat
extraCards mine theirs = size (difference mine theirs)

export
boringCards : SortedSet String -> List (SortedSet String) -> List String
boringCards mine others = Prelude.toList (foldl intersection mine others)

export
totalCards : List (SortedSet String) -> Nat
totalCards collections = size (foldl union empty collections)

export
splitShinyCards : SortedSet String -> (List String, List String)
splitShinyCards collection =
  (filter isShiny cards, filter (\card => not (isShiny card)) cards)
  where
    cards : List String
    cards = Prelude.toList collection

    isShiny : String -> Bool
    isShiny card = isPrefixOf "Shiny " card
