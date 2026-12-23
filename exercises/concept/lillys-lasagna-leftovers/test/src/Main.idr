module Main

import System
import Tester
import Tester.Runner

import LillysLasagnaLeftovers

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. preparation time for three layers"      (preparationTime ["sauce", "cheese", "macaroni"]) 57
  , testEq "1. preparation time for no layers"         (preparationTime []) 0
  , testEq "1. preparation time of a fast cook"        (preparationTime {minutesPerLayer = 5} ["sauce", "cheese"]) 10
  , testEq "2. usual time in the oven"                 expectedMinutesInOven 337
  , testEq "2. very short time in the oven"            (expectedMinutesInOven {style = VeryShort}) 137
  , testEq "2. shorter time in the oven"               (expectedMinutesInOven {style = Shorter}) 237
  , testEq "2. normal time in the oven"                (expectedMinutesInOven {style = Normal}) 337
  , testEq "2. longer time in the oven"                (expectedMinutesInOven {style = Longer}) 437
  , testEq "2. very long time in the oven"             (expectedMinutesInOven {style = VeryLong}) 537
  , testEq "3. usual remaining time"                   (remainingMinutesInOven 100) 237
  , testEq "3. remaining time for a longer style"      (remainingMinutesInOven {style = Longer} 100) 337
  , testEq "3. remaining time for a very short style"  (remainingMinutesInOven {style = VeryShort} 137) 0
  , testEq "4. both with the usual containers"         (splitLeftovers 20) 0
  , testEq "4. human with fewer containers"            (splitLeftovers {human = 4} 20) 6
  , testEq "4. alien with fewer containers"            (splitLeftovers {alien = 3} 25) 12
  , testEq "4. both with other numbers of containers"  (splitLeftovers {alien = 5, human = 12} 20) 3
  , testEq "5. leftovers without a weight"             (describeLeftovers Nothing) "Just split it"
  , testEq "5. no leftovers"                           (describeLeftovers (Just 0)) "Someone was hungry"
  , testEq "5. leftovers with a weight"                (describeLeftovers (Just 25)) "5 left over"
  , testEq "5. leftovers and fewer human containers"   (describeLeftovers {human = 5} (Just 40)) "25 left over"
  , testEq "5. leftovers and more alien containers"    (describeLeftovers {alien = 20} (Just 31)) "1 left over"
  , testEq "5. containers, but no weight"              (describeLeftovers {human = 5, alien = 5} Nothing) "Just split it"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
