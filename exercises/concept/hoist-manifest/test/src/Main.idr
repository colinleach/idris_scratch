module Main

import System
import Tester
import Tester.Runner

import HoistManifest

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare the parts of a value, since the exercise's types have no
-- `==` or `show`.
parts : Checked a -> Either (List String) a
parts (Ok value) = Right value
parts (Faults list) = Left list

fields : Manifest -> (String, Nat, Nat)
fields manifest = (manifest.rider, manifest.load, manifest.lamps)

manifestParts : Checked Manifest -> Either (List String) (String, Nat, Nat)
manifestParts checked = map fields (parts checked)

crewParts : Checked (List Manifest) -> Either (List String) (List (String, Nat, Nat))
crewParts checked = map (map fields) (parts checked)

tests : List Test
tests =
  [ testEq "1. both loads are known"          (sharedLoad (Just 80) (Just 95)) (Just 175)
  , testEq "1. the second load is missing"    (sharedLoad (Just 80) Nothing) Nothing
  , testEq "1. the first load is missing"     (sharedLoad Nothing (Just 95)) Nothing
  , testEq "2. pure"                          (parts (the (Checked Nat) (pure 5))) (Right 5)
  , testEq "2. both checks pass"              (parts ((+) <$> checkLoad 100 <*> checkLamps 2)) (Right 102)
  , testEq "2. only the first check fails"    (parts ((+) <$> checkLoad 400 <*> checkLamps 2)) (Left ["400 kg is too heavy"])
  , testEq "2. only the second check fails"   (parts ((+) <$> checkLoad 100 <*> checkLamps 0)) (Left ["no lamp"])
  , testEq "2. both checks fail"              (parts ((+) <$> checkLoad 400 <*> checkLamps 0)) (Left ["400 kg is too heavy", "no lamp"])
  , testEq "3. a good manifest"               (manifestParts (checkManifest "Sefa" 110 2)) (Right ("Sefa", 110, 2))
  , testEq "3. the heaviest load"             (manifestParts (checkManifest "Tobin" 300 1)) (Right ("Tobin", 300, 1))
  , testEq "3. one fault"                     (manifestParts (checkManifest "Tobin" 301 1)) (Left ["301 kg is too heavy"])
  , testEq "3. every fault"                   (manifestParts (checkManifest "" 450 0)) (Left ["no rider", "450 kg is too heavy", "no lamp"])
  , testEq "4. a good crew"                   (crewParts (checkCrew [("Sefa", 110, 2), ("Tobin", 140, 1)])) (Right [("Sefa", 110, 2), ("Tobin", 140, 1)])
  , testEq "4. faults of several riders"      (crewParts (checkCrew [("Sefa", 110, 0), ("", 140, 1), ("Brann", 310, 0)])) (Left ["no lamp", "no rider", "310 kg is too heavy", "no lamp"])
  , testEq "4. nobody"                        (crewParts (checkCrew [])) (Right [])
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
