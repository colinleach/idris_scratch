module BoutiqueSuggestions

export
sizes : Integer -> Integer -> List Integer
sizes smallest largest = [smallest, smallest + 2 .. largest]

export
allOutfits : List String -> List String -> List String
allOutfits tops bottoms =
  ["\{top} and \{bottom}" | top <- tops, bottom <- bottoms]

export
matchingOutfits : List (String, String) -> List (String, String) -> List String
matchingOutfits tops bottoms =
  [ "\{top} and \{bottom}"
  | (top, topColor) <- tops
  , (bottom, bottomColor) <- bottoms
  , topColor /= bottomColor
  ]

export
affordableOutfits : Integer -> List (String, Integer) -> List (String, Integer) -> List String
affordableOutfits budget tops bottoms =
  [ "\{top} and \{bottom} for \{show price}"
  | (top, topPrice) <- tops
  , (bottom, bottomPrice) <- bottoms
  , let price = topPrice + bottomPrice
  , price <= budget
  ]
