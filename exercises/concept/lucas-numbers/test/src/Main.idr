module Main

import System
import Tester
import Tester.Runner

import Data.Stream
import LucasNumbers

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

powersOfTwo : Integer -> Stream Integer
powersOfTwo n = n :: powersOfTwo (2 * n)

isClose : Double -> Double -> Bool
isClose x y = abs (x - y) < 1.0e-9

areClose : List Double -> List Double -> Bool
areClose [] [] = True
areClose (x :: xs) (y :: ys) = isClose x y && areClose xs ys
areClose _ _ = False

testClose : String -> Lazy (List Double) -> List Double -> Test
testClose description actual expected = test description $ do
  pure ()
  if areClose actual expected
    then pure ()
    else throwE "Expected \{show expected}, but got \{show actual}."

tests : List Test
tests =
  [ testEq "1. sums from 1 and 1"            (take 7 (sumsFrom 1 1)) [1, 1, 2, 3, 5, 8, 13]
  , testEq "1. sums from 0 and 10"           (take 5 (sumsFrom 0 10)) [0, 10, 10, 20, 30]
  , testEq "1. sums from a negative number"  (take 5 (sumsFrom (-3) 2)) [-3, 2, -1, 1, 0]
  , testEq "2. the start of the Lucas numbers" (take 6 lucasNumbers) [2, 1, 3, 4, 7, 11]
  , testEq "2. a later Lucas number"         (head (drop 50 lucasNumbers)) 28143753123
  , testEq "3. generate one number"          (generate 1) [2]
  , testEq "3. generate ten numbers"         (generate 10) [2, 1, 3, 4, 7, 11, 18, 29, 47, 76]
  , testEq "3. generate no numbers"          (generate 0) []
  , testEq "4. numbers up to 20"             (lucasUpTo 20) [2, 1, 3, 4, 7, 11, 18]
  , testEq "4. the limit is a Lucas number"  (lucasUpTo 29) [2, 1, 3, 4, 7, 11, 18, 29]
  , testEq "4. the smallest limit"           (lucasUpTo 2) [2, 1]
  , testClose "5. ratios of the powers of two" (take 3 (ratios (powersOfTwo 1))) [2.0, 2.0, 2.0]
  , testClose "5. ratios of the Lucas numbers" (take 4 (ratios (sumsFrom 2 1))) [0.5, 3.0, 1.3333333333333333, 1.75]
  , testClose "5. a later ratio"             (take 1 (drop 40 (ratios (sumsFrom 2 1)))) [1.618033988749895]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
