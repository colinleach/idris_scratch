module CoordinateTransformation

export
translate : Integer -> Integer -> ((Integer, Integer) -> (Integer, Integer))
translate dx dy = ?translate_rhs

export
scale : Integer -> Integer -> ((Integer, Integer) -> (Integer, Integer))
scale sx sy = ?scale_rhs

export
transformShape : ((Integer, Integer) -> (Integer, Integer)) -> (List (Integer, Integer) -> List (Integer, Integer))
transformShape f = ?transformShape_rhs

export
combine : ((Integer, Integer) -> (Integer, Integer)) -> ((Integer, Integer) -> (Integer, Integer)) -> ((Integer, Integer) -> (Integer, Integer))
combine f g = ?combine_rhs

export
keepOnCanvas : Integer -> Integer -> ((Integer, Integer) -> (Integer, Integer)) -> ((Integer, Integer) -> (Integer, Integer))
keepOnCanvas width height f = ?keepOnCanvas_rhs
