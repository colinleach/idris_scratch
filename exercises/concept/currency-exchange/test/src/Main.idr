module Main

import System
import Tester
import Tester.Runner

import CurrencyExchange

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
  [ testClose "1. exchange at a rate above one"          (exchangeMoney 100000 1.2) 83333.33333333333
  , testClose "1. exchange at a high rate"               (exchangeMoney 700000 10) 70000
  , testClose "1. exchange at a rate below one"          (exchangeMoney 100 0.25) 400
  , testClose "1. exchange an amount with a fraction"    (exchangeMoney 127.5 1.2) 106.25
  , testClose "1. exchange at a rate with two decimals"  (exchangeMoney 127.5 1.25) 102
  , testClose "2. change after spending a little"        (getChange 463000 5000) 458000
  , testClose "2. change with a fraction"                (getChange 127.5 120) 7.5
  , testClose "2. no change after spending everything"   (getChange 1250 1250) 0
  , testEq    "3. value of many large bills"             (valueOfBills 10000 128) 1280000
  , testEq    "3. value of small bills"                  (valueOfBills 5 128) 640
  , testEq    "3. value of no bills"                     (valueOfBills 50 0) 0
  , testEq    "4. bills in an exact amount"              (numberOfBills 60 20) 3
  , testEq    "4. bills when some money is left"         (numberOfBills 127.5 5) 25
  , testEq    "4. bills just below a whole number"       (numberOfBills 99.9 50) 1
  , testEq    "4. bills in too small an amount"          (numberOfBills 4.99 5) 0
  , testEq    "5. some money left over"                  (leftoverOfBills 127 20) 7
  , testEq    "5. nothing left over"                     (leftoverOfBills 60 20) 0
  , testEq    "5. everything left over"                  (leftoverOfBills 4 5) 4
  , testEq    "6. value in large bills"                  (exchangeableValue 127.25 1.2 10 20) 80
  , testEq    "6. value in small bills"                  (exchangeableValue 127.25 1.2 10 5) 95
  , testEq    "6. value too small for one bill"          (exchangeableValue 100000 10.61 10 1000000) 0
  , testEq    "6. value at a rate below one"             (exchangeableValue 1500 0.1 10 100) 13600
  , testEq    "6. value with no fee"                     (exchangeableValue 100 0.5 0 20) 200
  , testEq    "6. value just below another bill"         (exchangeableValue 124.9 1 25 10) 90
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
