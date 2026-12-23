module Main

import System
import Tester
import Tester.Runner

import CarsAssemble

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The same for a Double, which may have a small rounding error.
testClose : String -> Lazy Double -> Double -> Test
testClose description actual expected = test description $ do
  pure ()
  if abs (actual - expected) < 1.0e-9
     then pure ()
     else assertEq actual expected

tests : List Test
tests =
  [ testClose "1. success rate at speed 0"     (successRate 0) 0
  , testClose "1. success rate at speed 1"     (successRate 1) 1
  , testClose "1. success rate at speed 4"     (successRate 4) 1
  , testClose "1. success rate at speed 5"     (successRate 5) 0.9
  , testClose "1. success rate at speed 8"     (successRate 8) 0.9
  , testClose "1. success rate at speed 9"     (successRate 9) 0.8
  , testClose "1. success rate at speed 10"    (successRate 10) 0.77
  , testClose "2. production rate at speed 0"  (productionRatePerHour 0) 0
  , testClose "2. production rate at speed 1"  (productionRatePerHour 1) 221
  , testClose "2. production rate at speed 4"  (productionRatePerHour 4) 884
  , testClose "2. production rate at speed 6"  (productionRatePerHour 6) 1193.4
  , testClose "2. production rate at speed 8"  (productionRatePerHour 8) 1591.2
  , testClose "2. production rate at speed 9"  (productionRatePerHour 9) 1591.2
  , testClose "2. production rate at speed 10" (productionRatePerHour 10) 1701.7
  , testEq    "3. working items at speed 0"    (workingItemsPerMinute 0) 0
  , testEq    "3. working items at speed 1"    (workingItemsPerMinute 1) 3
  , testEq    "3. working items at speed 4"    (workingItemsPerMinute 4) 14
  , testEq    "3. working items at speed 5"    (workingItemsPerMinute 5) 16
  , testEq    "3. working items at speed 6"    (workingItemsPerMinute 6) 19
  , testEq    "3. working items at speed 8"    (workingItemsPerMinute 8) 26
  , testEq    "3. working items at speed 9"    (workingItemsPerMinute 9) 26
  , testEq    "3. working items at speed 10"   (workingItemsPerMinute 10) 28
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
