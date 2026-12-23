module CheeseClub

import Data.List
import Data.String

export
readRatings : List String -> List Integer
readRatings answers = ?readRatings_rhs

export
isEmphatic : List Integer -> Bool
isEmphatic ratings = ?isEmphatic_rhs

export
emphatics : List (List Integer) -> List (List Integer)
emphatics customers = ?emphatics_rhs

export
toBinary : List Integer -> List Integer
toBinary ratings = ?toBinary_rhs

export
toBinaryMatrix : List (List Integer) -> List (List Integer)
toBinaryMatrix customers = ?toBinaryMatrix_rhs

export
hardToPlease : List (List Integer) -> Maybe (List Integer)
hardToPlease matrix = ?hardToPlease_rhs

export
cheeseLovers : Nat -> List (List Integer) -> List (List Integer)
cheeseLovers minimum matrix = ?cheeseLovers_rhs
