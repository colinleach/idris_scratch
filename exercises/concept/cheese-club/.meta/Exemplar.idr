module CheeseClub

import Data.List
import Data.String

export
readRatings : List String -> List Integer
readRatings answers = mapMaybe parseInteger answers

export
isEmphatic : List Integer -> Bool
isEmphatic ratings = all (\rating => rating == 1 || rating == 5) ratings

export
emphatics : List (List Integer) -> List (List Integer)
emphatics customers = filter isEmphatic customers

export
toBinary : List Integer -> List Integer
toBinary ratings = map (\rating => if rating == 5 then 1 else 0) ratings

export
toBinaryMatrix : List (List Integer) -> List (List Integer)
toBinaryMatrix customers = map toBinary customers

export
hardToPlease : List (List Integer) -> Maybe (List Integer)
hardToPlease matrix = find (\row => not (any (== 1) row)) matrix

export
cheeseLovers : Nat -> List (List Integer) -> List (List Integer)
cheeseLovers minimum matrix =
  filter (\row => length (filter (== 1) row) >= minimum) matrix
