module Main

import System
import Tester
import Tester.Runner

import PipersPie

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The same for a Double, which may have a small rounding error.
isClose : Double -> Double -> Bool
isClose x y = abs (x - y) < 1.0e-9

testClose : String -> Lazy Double -> Double -> Test
testClose description actual expected = test description $ do
  pure ()
  if isClose actual expected then pure () else assertEq actual expected

areClose : List Double -> List Double -> Bool
areClose [] [] = True
areClose (x :: xs) (y :: ys) = isClose x y && areClose xs ys
areClose _ _ = False

testAllClose : String -> Lazy (List Double) -> List Double -> Test
testAllClose description actual expected = test description $ do
  pure ()
  if areClose actual expected then pure () else assertEq actual expected

tests : List Test
tests =
  [ testEq "1. factorial of 0"         (factorial 0) 1
  , testEq "1. factorial of 1"         (factorial 1) 1
  , testEq "1. factorial of 4"         (factorial 4) 24
  , testEq "1. factorial of 20"        (factorial 20) 2432902008176640000
  , testEq "2. double factorial of 0"  (doubleFactorial 0) 1
  , testEq "2. double factorial of 1"  (doubleFactorial 1) 1
  , testEq "2. double factorial of 2"  (doubleFactorial 2) 2
  , testEq "2. double factorial of 5"  (doubleFactorial 5) 15
  , testEq "2. double factorial of 6"  (doubleFactorial 6) 48
  , testEq "2. double factorial of 31" (doubleFactorial 31) 191898783962510625
  , testClose "3. limit of 0"          (pipersPi 0) 2
  , testClose "3. limit of 1"          (pipersPi 1) 2.6666666666666665
  , testClose "3. limit of 5"          (pipersPi 5) 3.1215007215007216
  , testClose "3. limit of 15"         (pipersPi 15) 3.1415797881375958
  , testAllClose "4. approximations for a limit of 0" (approximations 0) [2]
  , testAllClose "4. approximations for a limit of 3"
      (approximations 3)
      [2, 2.6666666666666665, 2.933333333333333, 3.0476190476190474]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
