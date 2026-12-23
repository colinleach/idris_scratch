module BoutiqueSuggestions

export
sizes : Integer -> Integer -> List Integer
sizes smallest largest = ?sizes_rhs

export
allOutfits : List String -> List String -> List String
allOutfits tops bottoms = ?allOutfits_rhs

export
matchingOutfits : List (String, String) -> List (String, String) -> List String
matchingOutfits tops bottoms = ?matchingOutfits_rhs

export
affordableOutfits : Integer -> List (String, Integer) -> List (String, Integer) -> List String
affordableOutfits budget tops bottoms = ?affordableOutfits_rhs
