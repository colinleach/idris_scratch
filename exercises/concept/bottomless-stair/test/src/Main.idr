module Main

import System
import Tester
import Tester.Runner

import BottomlessStair

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. a four-digit number"                 (digitSum 2026) 10
  , testEq "1. a single digit"                      (digitSum 7) 7
  , testEq "1. zero"                                (digitSum 0) 0
  , testEq "1. a number that ends in zeros"         (digitSum 5000) 5
  , testEq "1. a large number"                      (digitSum 987654) 39
  , testEq "2. zero in binary"                      (toBinary 0) [0]
  , testEq "2. one in binary"                       (toBinary 1) [1]
  , testEq "2. six in binary"                       (toBinary 6) [1, 1, 0]
  , testEq "2. a power of two in binary"            (toBinary 16) [1, 0, 0, 0, 0]
  , testEq "2. only ones in binary"                 (toBinary 31) [1, 1, 1, 1, 1]
  , testEq "3. two numbers with a common divisor"   (commonDivisor 48 18) 6
  , testEq "3. the smaller number first"            (commonDivisor 18 48) 6
  , testEq "3. the second number is zero"           (commonDivisor 7 0) 7
  , testEq "3. the first number is zero"            (commonDivisor 0 7) 7
  , testEq "3. no common divisor except one"        (commonDivisor 17 5) 1
  , testEq "3. numbers that need many steps"        (commonDivisor 89 55) 1
  , testEq "4. start on the floor"                  (highestLanding 0 1) (Just 1)
  , testEq "4. a power of two only goes down"       (highestLanding 10 16) (Just 16)
  , testEq "4. landing six with just enough steps"  (highestLanding 8 6) (Just 16)
  , testEq "4. landing six with one step too few"   (highestLanding 7 6) Nothing
  , testEq "4. landing seven"                       (highestLanding 100 7) (Just 52)
  , testEq "4. landing 27 climbs very high"         (highestLanding 200 27) (Just 9232)
  , testEq "4. landing 27 needs many steps"         (highestLanding 100 27) Nothing
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
