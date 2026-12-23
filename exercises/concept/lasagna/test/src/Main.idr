module Main

import System
import Tester
import Tester.Runner

import Lasagna

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. expected minutes in the oven"                 expectedMinutesInOven 40
  , testEq "2. remaining minutes, after 25 minutes"          (remainingMinutesInOven 25) 15
  , testEq "2. remaining minutes, just put in the oven"      (remainingMinutesInOven 0) 40
  , testEq "2. remaining minutes, when the lasagna is ready" (remainingMinutesInOven 40) 0
  , testEq "2. remaining minutes, after 30 minutes"          (remainingMinutesInOven 30) 10
  , testEq "3. preparation time for one layer"               (preparationTime 1) 2
  , testEq "3. preparation time for two layers"              (preparationTime 2) 4
  , testEq "3. preparation time for four layers"             (preparationTime 4) 8
  , testEq "3. preparation time for twelve layers"           (preparationTime 12) 24
  , testEq "4. total time for one layer"                     (totalTime 1 30) 32
  , testEq "4. total time for three layers"                  (totalTime 3 20) 26
  , testEq "4. total time for four layers"                   (totalTime 4 8) 16
  , testEq "4. total time before the lasagna is in the oven" (totalTime 5 0) 10
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
