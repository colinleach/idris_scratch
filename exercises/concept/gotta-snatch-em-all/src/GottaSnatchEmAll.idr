module GottaSnatchEmAll

import Data.SortedSet
import Data.String

export
newCollection : List String -> SortedSet String
newCollection cards = ?newCollection_rhs

export
addCard : String -> SortedSet String -> (Bool, SortedSet String)
addCard card collection = ?addCard_rhs

export
tradeCard : String -> String -> SortedSet String -> Maybe (SortedSet String)
tradeCard mine theirs collection = ?tradeCard_rhs

export
extraCards : SortedSet String -> SortedSet String -> Nat
extraCards mine theirs = ?extraCards_rhs

export
boringCards : SortedSet String -> List (SortedSet String) -> List String
boringCards mine others = ?boringCards_rhs

export
totalCards : List (SortedSet String) -> Nat
totalCards collections = ?totalCards_rhs

export
splitShinyCards : SortedSet String -> (List String, List String)
splitShinyCards collection = ?splitShinyCards_rhs
