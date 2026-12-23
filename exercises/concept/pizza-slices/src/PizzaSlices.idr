module PizzaSlices

import Data.Maybe
import Data.String

export
wholeSize : Maybe Double -> Maybe Integer
wholeSize size = ?wholeSize_rhs

export
sliceSize : Maybe Double -> Maybe Integer -> Maybe Double
sliceSize diameter slices = ?sliceSize_rhs

export
sliceSizeFromText : String -> String -> Maybe Double
sliceSizeFromText diameter slices = ?sliceSizeFromText_rhs

export
biggerSlice : Maybe Double -> Maybe Double -> String
biggerSlice sizeA sizeB = ?biggerSlice_rhs
