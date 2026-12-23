module Main

import System
import Tester
import Tester.Runner

import CoordinateTransformation

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

mirror : (Integer, Integer) -> (Integer, Integer)
mirror (x, y) = (y, x)

moveUp : (Integer, Integer) -> (Integer, Integer)
moveUp (x, y) = (x, y + 10)

moveLeft : (Integer, Integer) -> (Integer, Integer)
moveLeft (x, y) = (x - 5, y)

moveDown : (Integer, Integer) -> (Integer, Integer)
moveDown (x, y) = (x, y - 5)

moveRight : (Integer, Integer) -> (Integer, Integer)
moveRight (x, y) = (x + 4, y)

-- Applies a function several times.
repeated : Nat -> ((Integer, Integer) -> (Integer, Integer)) -> (Integer, Integer) -> (Integer, Integer)
repeated Z _ point = point
repeated (S k) f point = repeated k f (f point)

tests : List Test
tests =
  [ testEq "1. translate a point"                      (translate 2 0 (4, 8)) (6, 8)
  , testEq "1. translate by negative distances"        (translate (-3) (-10) (4, 8)) (1, -2)
  , testEq "1. use a translation twice"                (repeated 2 (translate 2 5) (0, 0)) (4, 10)
  , testEq "2. scale a point"                          (scale 2 2 (6, -3)) (12, -6)
  , testEq "2. scale by different factors"             (scale 2 5 (6, -3)) (12, -15)
  , testEq "2. use a scaling twice"                    (repeated 2 (scale 3 1) (1, 1)) (9, 1)
  , testEq "3. transform a triangle"                   (transformShape mirror [(0, 0), (4, 0), (0, 3)]) [(0, 0), (0, 4), (3, 0)]
  , testEq "3. transform a shape without points"       (transformShape mirror []) []
  , testEq "3. transform several shapes"               (map (transformShape mirror) [[(1, 2)], [(3, 4), (5, 6)]]) [[(2, 1)], [(4, 3), (6, 5)]]
  , testEq "4. combine two transformations"            (combine moveUp mirror (1, 2)) (12, 1)
  , testEq "4. combine them in the other order"        (combine mirror moveUp (1, 2)) (2, 11)
  , testEq "4. use a combination twice"                (repeated 2 (combine moveUp mirror) (1, 2)) (11, 12)
  , testEq "5. result inside the canvas"               (keepOnCanvas 10 10 mirror (3, 4)) (4, 3)
  , testEq "5. result in the top right corner"         (keepOnCanvas 8 6 mirror (6, 8)) (8, 6)
  , testEq "5. result on the left edge"                (keepOnCanvas 10 10 mirror (5, 0)) (0, 5)
  , testEq "5. result on the bottom edge"              (keepOnCanvas 10 10 mirror (0, 5)) (5, 0)
  , testEq "5. result too far to the right"            (keepOnCanvas 8 10 mirror (1, 9)) (1, 9)
  , testEq "5. result too far up"                      (keepOnCanvas 10 8 mirror (9, 1)) (9, 1)
  , testEq "5. result too far to the left"             (keepOnCanvas 10 10 moveLeft (1, 2)) (1, 2)
  , testEq "5. result too far down"                    (keepOnCanvas 10 10 moveDown (1, 2)) (1, 2)
  , testEq "5. repeat until the point reaches the edge" (repeated 3 (keepOnCanvas 10 10 moveRight) (1, 0)) (9, 0)
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
