module CoordinateTransformation

export
translate : Integer -> Integer -> ((Integer, Integer) -> (Integer, Integer))
translate dx dy = \point => (fst point + dx, snd point + dy)

export
scale : Integer -> Integer -> ((Integer, Integer) -> (Integer, Integer))
scale sx sy (x, y) = (x * sx, y * sy)

export
transformShape : ((Integer, Integer) -> (Integer, Integer)) -> (List (Integer, Integer) -> List (Integer, Integer))
transformShape f = map f

export
combine : ((Integer, Integer) -> (Integer, Integer)) -> ((Integer, Integer) -> (Integer, Integer)) -> ((Integer, Integer) -> (Integer, Integer))
combine f g point = g (f point)

isOnCanvas : Integer -> Integer -> (Integer, Integer) -> Bool
isOnCanvas width height (x, y) = 0 <= x && x <= width && 0 <= y && y <= height

export
keepOnCanvas : Integer -> Integer -> ((Integer, Integer) -> (Integer, Integer)) -> ((Integer, Integer) -> (Integer, Integer))
keepOnCanvas width height f point =
  let moved = f point
  in if isOnCanvas width height moved then moved else point
