module TracksOnTracksOnTracks

import Data.List

export
newList : List String
newList = ?newList_rhs

export
existingList : List String
existingList = ?existingList_rhs

export
addLanguage : String -> List String -> List String
addLanguage language languages = ?addLanguage_rhs

export
countLanguages : List String -> Nat
countLanguages languages = ?countLanguages_rhs

export
reverseList : List String -> List String
reverseList languages = ?reverseList_rhs

export
nextLanguage : List String -> Maybe String
nextLanguage languages = ?nextLanguage_rhs

export
excitingList : List String -> Bool
excitingList languages = ?excitingList_rhs
