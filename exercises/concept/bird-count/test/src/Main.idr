module Main

import System
import Tester
import Tester.Runner

import BirdCount

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. today without any counts"               (today []) Nothing
  , testEq "1. today with one count"                   (today [7]) (Just 7)
  , testEq "1. today with several counts"              (today [2, 4, 11, 10, 6, 8]) (Just 2)
  , testEq "2. first bird ever"                        (incrementDayCount []) [1]
  , testEq "2. first bird today"                       (incrementDayCount [0, 3, 5]) [1, 3, 5]
  , testEq "2. one more bird today"                    (incrementDayCount [4, 2, 1, 0, 10]) [5, 2, 1, 0, 10]
  , testEq "3. day without birds, without any counts"  (hasDayWithoutBirds []) False
  , testEq "3. day without birds today"                (hasDayWithoutBirds [0, 1, 3]) True
  , testEq "3. day without birds at the end"           (hasDayWithoutBirds [4, 4, 0]) True
  , testEq "3. no day without birds"                   (hasDayWithoutBirds [3, 8, 1, 5]) False
  , testEq "4. total without any counts"               (totalBirds []) 0
  , testEq "4. total of one count"                     (totalBirds [6]) 6
  , testEq "4. total of several counts"                (totalBirds [4, 0, 9, 0, 5]) 18
  , testEq "5. busy days without any counts"           (busyDays []) 0
  , testEq "5. no busy days"                           (busyDays [1, 4, 0]) 0
  , testEq "5. five birds make a busy day"             (busyDays [4, 5, 0]) 1
  , testEq "5. several busy days"                      (busyDays [10, 6, 4, 0, 9, 5]) 4
  , testEq "6. fix no counts"                          (fixCounts []) []
  , testEq "6. fix one count"                          (fixCounts [0]) [1]
  , testEq "6. fix several counts"                     (fixCounts [4, 0, 9]) [5, 1, 10]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
