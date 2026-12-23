module Main

import System
import Tester
import Tester.Runner

import Data.List
import Data.Nat
import Data.So
import GuardiansScale

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The compiler checks that nobody gets past the guardian without a proof.
failing "Can't find an implementation for LTE"
  tooHeavyTogether : String
  tooHeavyTogether = crossTogether 11 10

failing "Can't find an implementation for NonEmpty"
  callNobody : String
  callNobody = callFirst []

tests : List Test
tests =
  [ testEq "1. cross with two loads"           (crossTogether 8 9) "You may cross with 17 kg."
  , testEq "1. two loads that are just light enough" (crossTogether 10 10) "You may cross with 20 kg."
  , testEq "1. one empty pack"                 (crossTogether 0 13) "You may cross with 13 kg."
  , testEq "2. two loads that are light enough" (tryTogether 3 4) "You may cross with 7 kg."
  , testEq "2. the heaviest loads"             (tryTogether 15 5) "You may cross with 20 kg."
  , testEq "2. two loads that are too heavy"   (tryTogether 15 6) "The bridge does not bear 21 kg."
  , testEq "2. one load that is too heavy"     (tryTogether 30 0) "The bridge does not bear 30 kg."
  , testEq "3. call the first of three"        (callFirst ["Sefa", "Tobin", "Ilva"]) "Step on the scale, Sefa."
  , testEq "3. call the only one"              (callFirst ["Brann"]) "Step on the scale, Brann."
  , testEq "4. somebody is waiting"            (callNext ["Tobin", "Ilva"]) "Step on the scale, Tobin."
  , testEq "4. nobody is waiting"              (callNext []) "Nobody is waiting."
  , testEq "5. the first word is long enough"  (tryWords ["stone", "bridge"]) (Just "The guardian hears: stone")
  , testEq "5. a later word is long enough"    (tryWords ["door", "key", "lantern", "stone"]) (Just "The guardian hears: lantern")
  , testEq "5. every word is too short"        (tryWords ["door", "key"]) Nothing
  , testEq "5. no words"                       (tryWords []) Nothing
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
