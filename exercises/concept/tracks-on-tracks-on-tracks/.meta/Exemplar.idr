module TracksOnTracksOnTracks

import Data.List

export
newList : List String
newList = []

export
existingList : List String
existingList = ["Idris", "Clojure", "Haskell"]

export
addLanguage : String -> List String -> List String
addLanguage language languages = language :: languages

export
countLanguages : List String -> Nat
countLanguages languages = length languages

export
reverseList : List String -> List String
reverseList languages = reverse languages

export
nextLanguage : List String -> Maybe String
nextLanguage languages = head' languages

export
excitingList : List String -> Bool
excitingList ("Idris" :: _) = True
excitingList [_, "Idris"] = True
excitingList [_, "Idris", _] = True
excitingList _ = False
