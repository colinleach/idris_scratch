module Main

import System
import Tester
import Tester.Runner

import Control.Monad.Trans
import Data.List
import Data.String
import CaptainsLog

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

testIO : (Eq a, Show a) => String -> Lazy (IO a) -> a -> Test
testIO description action expected = test description $ do
  pure ()
  actual <- lift action
  assertEq actual expected

-- The results of many calls. The numbers of calls are so large that a right
-- solution practically never fails.
repeat : Nat -> IO a -> IO (List a)
repeat times action = traverse (\_ => action) [1..times]

-- The first of many results that is not right.
firstWrong : (a -> Bool) -> Nat -> IO a -> IO (Maybe a)
firstWrong isRight times action = do
  results <- repeat times action
  pure (find (\x => not (isRight x)) results)

-- The different results of many calls, in order.
different : Ord a => Nat -> IO a -> IO (List a)
different times action = do
  results <- repeat times action
  pure (sort (nub results))

-- Whether a test is true for at least one of many results.
sometimes : (a -> Bool) -> Nat -> IO a -> IO Bool
sometimes isWanted times action = do
  results <- repeat times action
  pure (any isWanted results)

planets : List Char
planets = unpack "DHJKLMNRTY"

isRegistryNumber : String -> Bool
isRegistryNumber text =
  case unpack text of
    ('N' :: 'C' :: 'C' :: '-' :: digits@(first :: _)) =>
      length digits == 4 && all isDigit digits && first /= '0'
    _ => False

-- Whether a number has at most one decimal place, apart from rounding errors.
isRounded : Double -> Bool
isRounded x = abs (x * 10 - floor (x * 10 + 0.5)) < 0.00001

isLogEntry : String -> Bool
isLogEntry text =
  case words text of
    ["Stardate", date, "met", starship, "at", "a", "class", planet, "planet."] =>
      let number = the Double (cast (pack (filter (/= ':') (unpack date)))) in
        isSuffixOf ":" date && number >= 41000 && number <= 42000 && isRounded number
          && isRegistryNumber starship
          && any (\class' => pack [class'] == planet) planets
    _ => False

starships : List String
starships = ["NCC-1228", "NCC-1476", "NCC-3978", "NCC-5011", "NCC-7039"]

tests : List Test
tests =
  [ testIO "1. every planetary class is possible, and no other" (different 2000 randomPlanetClass) planets
  , testIO "2. registry numbers are right"         (firstWrong isRegistryNumber 45000 randomRegistryNumber) Nothing
  , testIO "2. there are low registry numbers"     (sometimes (< "NCC-1100") 3000 randomRegistryNumber) True
  , testIO "2. there are high registry numbers"    (sometimes (> "NCC-9900") 3000 randomRegistryNumber) True
  , testIO "3. stardates are in the first season"  (firstWrong (\date => date >= 41000 && date <= 42000) 2000 randomStardate) Nothing
  , testIO "3. there are early stardates"          (sometimes (< 41010) 3000 randomStardate) True
  , testIO "3. there are late stardates"           (sometimes (> 41990) 3000 randomStardate) True
  , testIO "3. stardates are not rounded"          (sometimes (\date => not (isRounded date)) 100 randomStardate) True
  , testIO "4. rounded stardates are in the first season" (firstWrong (\date => date >= 41000 && date <= 42000) 2000 randomRoundedStardate) Nothing
  , testIO "4. rounded stardates have one decimal place" (firstWrong isRounded 2000 randomRoundedStardate) Nothing
  , testIO "4. rounded stardates are not all whole numbers" (sometimes (\date => date /= floor date) 100 randomRoundedStardate) True
  , testIO "4. there are early rounded stardates"  (sometimes (< 41010) 3000 randomRoundedStardate) True
  , testIO "4. there are late rounded stardates"   (sometimes (> 41990) 3000 randomRoundedStardate) True
  , testIO "5. log entries are right"              (firstWrong isLogEntry 500 randomLogEntry) Nothing
  , testIO "5. log entries are different"          (map (\entries => length entries > 5) (different 20 randomLogEntry)) True
  , testIO "6. every starship is possible, and no other" (different 1000 (pickStarship starships)) (map Just starships)
  , testIO "6. a single starship"                  (different 20 (pickStarship ["NCC-1701"])) [Just "NCC-1701"]
  , testIO "6. no starships"                       (pickStarship []) Nothing
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
