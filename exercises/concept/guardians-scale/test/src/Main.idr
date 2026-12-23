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
failing "Can't find an implementation for LTE 21 20"
  tooHeavy : String
  tooHeavy = cross 21

failing "Can't find an implementation for LTE"
  tooHeavyTogether : String
  tooHeavyTogether = crossTogether 11 10

failing "Can't find an implementation for NonEmpty"
  callNobody : String
  callNobody = callFirst []

failing "Can't find an implementation for So"
  tooShort : String
  tooShort = answer "hush"

tests : List Test
tests =
  [ testEq "1. cross with a load"              (cross 13) "You may cross with 13 kg."
  , testEq "1. cross with the heaviest load"   (cross 20) "You may cross with 20 kg."
  , testEq "2. a load that is light enough"    (tryToCross 7) "You may cross with 7 kg."
  , testEq "2. the heaviest load"              (tryToCross 20) "You may cross with 20 kg."
  , testEq "2. a load that is too heavy"       (tryToCross 21) "The bridge does not bear 21 kg."
  , testEq "3. cross with two loads"           (crossTogether 8 9) "You may cross with 17 kg."
  , testEq "3. two loads that are just light enough" (crossTogether 10 10) "You may cross with 20 kg."
  , testEq "4. call the first of three"        (callFirst ["Sefa", "Tobin", "Ilva"]) "Step on the scale, Sefa."
  , testEq "4. call the only one"              (callFirst ["Brann"]) "Step on the scale, Brann."
  , testEq "5. somebody is waiting"            (callNext ["Tobin", "Ilva"]) "Step on the scale, Tobin."
  , testEq "5. nobody is waiting"              (callNext []) "Nobody is waiting."
  , testEq "6. a long word"                    (answer "lantern") "The guardian hears: lantern"
  , testEq "6. a word of five letters"         (answer "stone") "The guardian hears: stone"
  , testEq "7. the first word is long enough"  (tryWords ["stone", "bridge"]) (Just "The guardian hears: stone")
  , testEq "7. a later word is long enough"    (tryWords ["door", "key", "lantern", "stone"]) (Just "The guardian hears: lantern")
  , testEq "7. every word is too short"        (tryWords ["door", "key"]) Nothing
  , testEq "7. no words"                       (tryWords []) Nothing
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
