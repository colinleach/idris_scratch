module Main

import System
import Tester
import Tester.Runner

import LibrariansLedger

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. balance without entries"                (balance 70 []) 70
  , testEq "1. balance after fines"                    (balance 50 [20, 30]) 100
  , testEq "1. balance after fines and payments"       (balance 100 [50, -200, 90]) 40
  , testEq "1. balance below zero"                     (balance 0 [20, -50]) (-30)
  , testEq "2. protected balance without entries"      (protectedBalance 70 []) 70
  , testEq "2. protected balance that stays above zero" (protectedBalance 100 [50, -110]) 40
  , testEq "2. too large a payment at the end"         (protectedBalance 500 [100, -300, -450]) 0
  , testEq "2. too large a payment in the middle"      (protectedBalance 100 [50, -200, 30]) 30
  , testEq "2. too large a payment at the start"       (protectedBalance 0 [-10, 50]) 50
  , testEq "3. largest entry of none"                  (largestEntry []) Nothing
  , testEq "3. largest entry of one"                   (largestEntry [25]) (Just 25)
  , testEq "3. largest entry of several"               (largestEntry [20, -90, 80, 35]) (Just 80)
  , testEq "3. largest entry when all are payments"    (largestEntry [-20, -10, -40]) (Just (-10))
  , testEq "4. highest balance without entries"        (highestBalance 70 []) 70
  , testEq "4. highest balance in the middle"          (highestBalance 50 [-30, 90, -20]) 110
  , testEq "4. highest balance at the start"           (highestBalance 50 [-30, 10]) 50
  , testEq "4. highest balance at the end"             (highestBalance 0 [50, -30, 80]) 100
  , testEq "4. highest balance below zero"             (highestBalance (-20) [-5]) (-20)
  , testEq "5. running balance without entries"        (runningBalance 70 []) []
  , testEq "5. running balance from zero"              (runningBalance 0 [50, -30, -20, 100]) [50, 20, 0, 100]
  , testEq "5. running balance from another amount"    (runningBalance 10 [5, 20, -30]) [15, 35, 5]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
