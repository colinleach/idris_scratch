module Main

import System
import Tester
import Tester.Runner

import HarvestFestival

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare the parts of a value, since the exercise's types have no
-- `==` or `show`.
testTally : String -> Lazy Tally -> (Nat, Nat, Nat) -> Test
testTally description actual expected =
  testEq description (fruit actual) expected
  where
    fruit : Tally -> (Nat, Nat, Nat)
    fruit tally = (tally.apples, tally.pears, tally.plums)

testChampion : String -> Lazy Champion -> Maybe (String, Nat) -> Test
testChampion description actual expected =
  testEq description (parts actual) expected
  where
    parts : Champion -> Maybe (String, Nat)
    parts Nobody = Nothing
    parts (Grower name weight) = Just (name, weight)

tests : List Test
tests =
  [ testTally "1. combine two tallies"               (MkTally 12 0 30 <+> MkTally 5 8 0) (17, 8, 30)
  , testTally "1. combine three tallies"             (MkTally 1 2 3 <+> MkTally 10 20 30 <+> MkTally 100 200 300) (111, 222, 333)
  , testTally "2. an empty tally"                    neutral (0, 0, 0)
  , testTally "2. an empty tally changes nothing"    (neutral <+> MkTally 4 5 6 <+> neutral) (4, 5, 6)
  , testTally "2. harvest of three growers"          (totalHarvest [MkTally 12 0 30, MkTally 5 8 0, MkTally 3 3 3]) (20, 11, 33)
  , testTally "2. harvest of nobody"                 (totalHarvest []) (0, 0, 0)
  , testChampion "3. the second pumpkin is heavier"  (Grower "Ines" 41 <+> Grower "Tom" 57) (Just ("Tom", 57))
  , testChampion "3. the first pumpkin is heavier"   (Grower "Ines" 41 <+> Grower "Tom" 39) (Just ("Ines", 41))
  , testChampion "3. two pumpkins of the same weight" (Grower "Ines" 41 <+> Grower "Tom" 41) (Just ("Ines", 41))
  , testChampion "3. nobody on the left"             (Nobody <+> Grower "Tom" 57) (Just ("Tom", 57))
  , testChampion "3. nobody on the right"            (Grower "Tom" 0 <+> Nobody) (Just ("Tom", 0))
  , testChampion "3. nobody at all"                  (Nobody <+> Nobody) Nothing
  , testChampion "4. no champion yet"                neutral Nothing
  , testChampion "4. champion of three growers"      (findChampion [("Ines", 41), ("Tom", 57), ("Yuki", 52)]) (Just ("Tom", 57))
  , testChampion "4. champion by coming first"       (findChampion [("Ines", 41), ("Yuki", 52), ("Tom", 52)]) (Just ("Yuki", 52))
  , testChampion "4. champion of nobody"             (findChampion []) Nothing
  , testTally "5. combine tables of tallies"         (combineTables [[MkTally 1 0 0, MkTally 0 2 0], [], [MkTally 5 5 5]]) (6, 7, 5)
  , testChampion "5. combine tables of champions"    (combineTables [[Grower "Ines" 41], [Grower "Tom" 57, Nobody]]) (Just ("Tom", 57))
  , testEq "5. combine tables of strings"            (combineTables [["har", "vest"], [" "], ["festival"]]) "harvest festival"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
