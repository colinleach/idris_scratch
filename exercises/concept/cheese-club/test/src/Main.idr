module Main

import System
import Tester
import Tester.Runner

import CheeseClub

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. only ratings"                             (readRatings ["3", "5", "1"]) [3, 5, 1]
  , testEq "1. other answers among the ratings"          (readRatings ["yum", "4", "", "2", "no idea"]) [4, 2]
  , testEq "1. no ratings at all"                        (readRatings ["I like tea"]) []
  , testEq "2. all ratings are 1 or 5"                   (isEmphatic [1, 5, 5, 1, 5]) True
  , testEq "2. all ratings are 5"                        (isEmphatic [5, 5]) True
  , testEq "2. one other rating"                         (isEmphatic [1, 5, 5, 1, 4]) False
  , testEq "2. many other ratings"                       (isEmphatic [2, 3, 4, 4, 1]) False
  , testEq "3. some emphatic customers"
      (emphatics [[2, 3, 5, 1, 1], [1, 1, 5, 5, 1], [4, 5, 5, 3, 2], [5, 5, 1, 1, 5]])
      [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]]
  , testEq "3. no emphatic customers"                    (emphatics [[2, 3], [1, 4]]) []
  , testEq "4. ratings to binary"                        (toBinary [1, 1, 5, 5, 1]) [0, 0, 1, 1, 0]
  , testEq "4. no ratings to binary"                     (toBinary []) []
  , testEq "5. matrix for two customers"
      (toBinaryMatrix [[1, 1, 5, 5, 1], [5, 5, 1, 1, 5]])
      [[0, 0, 1, 1, 0], [1, 1, 0, 0, 1]]
  , testEq "5. matrix for no customers"                  (toBinaryMatrix []) []
  , testEq "6. one customer likes nothing"               (hardToPlease [[1, 0, 0], [0, 0, 0], [0, 1, 1]]) (Just [0, 0, 0])
  , testEq "6. everybody likes something"                (hardToPlease [[1, 0], [0, 1], [1, 1]]) Nothing
  , testEq "6. nobody to ask"                            (hardToPlease []) Nothing
  , testEq "7. customers who like at least two cheeses"
      (cheeseLovers 2 [[1, 0, 0], [1, 1, 0], [0, 0, 0], [1, 1, 1]])
      [[1, 1, 0], [1, 1, 1]]
  , testEq "7. customers who like at least three cheeses"
      (cheeseLovers 3 [[1, 0, 0], [1, 1, 0], [0, 0, 0], [1, 1, 1]])
      [[1, 1, 1]]
  , testEq "7. nobody likes that many cheeses"           (cheeseLovers 3 [[1, 0, 0], [1, 1, 0]]) []
  , testEq "7. everybody likes at least zero cheeses"    (cheeseLovers 0 [[0, 0], [1, 0]]) [[0, 0], [1, 0]]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
