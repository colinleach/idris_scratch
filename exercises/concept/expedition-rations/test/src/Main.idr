module Main

import System
import Tester
import Tester.Runner

import ExpeditionRations

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. crates that are exactly enough"       (cratesToBuy 4 2) 1
  , testEq "1. crates with some rations to spare"    (cratesToBuy 10 3) 4
  , testEq "1. crates when one ration is missing"    (cratesToBuy 3 3) 2
  , testEq "1. crates for a single ration"           (cratesToBuy 1 1) 1
  , testEq "1. crates for a journey without rations" (cratesToBuy 6 0) 0
  , testEq "2. no spare rations"                     (spareRations 4 2) 0
  , testEq "2. a few spare rations"                  (spareRations 10 3) 2
  , testEq "2. nearly a whole crate to spare"        (spareRations 3 3) 7
  , testEq "3. cost of one crate"                    (supplyCost 4 2) 12
  , testEq "3. cost of four crates"                  (supplyCost 10 3) 48
  , testEq "3. cost of five crates"                  (supplyCost 5 8) 50
  , testEq "3. cost of six crates"                   (supplyCost 15 3) 60
  , testEq "3. cost of no crates"                    (supplyCost 6 0) 0
  , testEq "4. shared cost that divides exactly"     (costPerTraveler 15 3) 4
  , testEq "4. shared cost that is rounded up"       (costPerTraveler 10 3) 5
  , testEq "4. cost for a single traveler"           (costPerTraveler 1 20) 36
  , testEq "4. cost shared by many travelers"        (costPerTraveler 100 1) 2
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
