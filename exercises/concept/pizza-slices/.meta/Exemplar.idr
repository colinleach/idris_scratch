module PizzaSlices

import Data.Maybe
import Data.String

export
wholeSize : Maybe Double -> Maybe Integer
wholeSize (Just size) = Just (cast size)
wholeSize Nothing = Nothing

area : Double -> Integer -> Double
area diameter slices =
  let radius = diameter / 2
  in pi * radius * radius / cast slices

export
sliceSize : Maybe Double -> Maybe Integer -> Maybe Double
sliceSize (Just diameter) (Just slices) =
  if diameter >= 0 && slices >= 1
    then Just (area diameter slices)
    else Nothing
sliceSize _ _ = Nothing

export
sliceSizeFromText : String -> String -> Maybe Double
sliceSizeFromText diameter slices =
  sliceSize (parseDouble diameter) (parseInteger slices)

export
biggerSlice : Maybe Double -> Maybe Double -> String
biggerSlice sizeA sizeB =
  -- Every real size is larger than -1, even a size of 0.
  let
    a = fromMaybe (-1) sizeA
    b = fromMaybe (-1) sizeB
  in
    if a > b then "Slice A is bigger"
    else if b > a then "Slice B is bigger"
    else "Neither slice is bigger"
