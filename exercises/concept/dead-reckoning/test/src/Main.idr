module Main

import System
import Tester
import Tester.Runner

import DeadReckoning

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare pairs of coordinates, since the exercise's type has no
-- `==` or `show`.
coordinates : Vector -> (Integer, Integer)
coordinates vector = (vector.x, vector.y)

testVector : String -> Lazy Vector -> (Integer, Integer) -> Test
testVector description actual expected =
  testEq description (coordinates actual) expected

tests : List Test
tests =
  [ testVector "1. the starting point"           0 (0, 0)
  , testVector "1. another literal"              5 (5, 5)
  , testVector "2. add two vectors"              (MkVector 1 2 + MkVector 3 (-1)) (4, 1)
  , testVector "2. add negative coordinates"     (MkVector (-5) (-2) + MkVector (-1) 7) (-6, 5)
  , testVector "2. add the starting point"       (MkVector 5 7 + 0) (5, 7)
  , testVector "3. turn a vector around"         (negate (MkVector 4 (-2))) (-4, 2)
  , testVector "3. a minus sign"                 (-(MkVector (-3) 0)) (3, 0)
  , testVector "3. subtract two vectors"         (MkVector 1 2 - MkVector 3 (-1)) (-2, 3)
  , testVector "3. subtract a vector from itself" (MkVector 4 9 - MkVector 4 9) (0, 0)
  , testVector "4. repeat a stride three times"  (3 *. MkVector 2 (-1)) (6, -3)
  , testVector "4. repeat a stride zero times"   (0 *. MkVector 2 (-1)) (0, 0)
  , testVector "4. repeat a stride backwards"    ((-2) *. MkVector 1 4) (-2, -8)
  , testVector "4. repeat a stride, then add"    (MkVector 1 1 + 3 *. MkVector 2 (-1)) (7, -2)
  , testEq "5. a course of three strides"        (map coordinates (course 0 [MkVector 1 2, MkVector 3 0, MkVector 0 (-5)])) [(0, 0), (1, 2), (4, 2), (4, -3)]
  , testEq "5. a course without strides"         (map coordinates (course (MkVector 5 6) [])) [(5, 6)]
  , testEq "5. a course from another position"   (map coordinates (course (MkVector 10 2) [MkVector (-4) (-3), MkVector (-4) (-3)])) [(10, 2), (6, -1), (2, -4)]
  , testEq "6. distance between two positions"   (MkVector 1 2 <-> MkVector 4 (-2)) 7
  , testEq "6. distance the other way round"     (MkVector 4 (-2) <-> MkVector 1 2) 7
  , testEq "6. no distance"                      (MkVector 3 3 <-> MkVector 3 3) 0
  , testEq "6. distance after a stride"          (MkVector 1 1 + MkVector 2 0 <-> 0) 4
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
