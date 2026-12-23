module Main

import System
import Tester
import Tester.Runner

import Data.Vect
import Decidable.Equality
import Faceid2

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- Whether an answer is a Yes, without its proof.
saysYes : Dec claim -> Bool
saysYes (Yes _) = True
saysYes (No _) = False

-- The compiler checks that nobody can enter without a proof.
failing "Can't find an implementation for"
  sneakIn : String
  sneakIn = enter Oval Round

shapes : List Shape
shapes = [Oval, Round, Square]

tests : List Test
tests =
  [ testEq "1. green and green eyes"        (saysYes (decEq Green Green)) True
  , testEq "1. blue and blue eyes"          (saysYes (decEq Blue Blue)) True
  , testEq "1. green and blue eyes"         (saysYes (decEq Green Blue)) False
  , testEq "1. blue and green eyes"         (saysYes (decEq Blue Green)) False
  , testEq "2. all pairs of shapes"         (map (\shape1 => map (\shape2 => saysYes (decEq shape1 shape2)) shapes) shapes) [[True, False, False], [False, True, False], [False, False, True]]
  , testEq "3. the same face"               (areSameFace (Oval, Green) (Oval, Green)) True
  , testEq "3. faces with other eyes"       (areSameFace (Oval, Green) (Oval, Blue)) False
  , testEq "3. faces of another shape"      (areSameFace (Round, Blue) (Square, Blue)) False
  , testEq "3. entirely different faces"    (areSameFace (Oval, Green) (Square, Blue)) False
  , testEq "4. the right shape"             (tryToEnter Square Square) "Welcome!"
  , testEq "4. the wrong shape"             (tryToEnter Square Oval) "Go away!"
  , testEq "5. a code of four digits"       (toCode [3, 1, 4, 1]) (Just [3, 1, 4, 1])
  , testEq "5. a code of three digits"      (toCode [3, 1, 4]) Nothing
  , testEq "5. a code of five digits"       (toCode [3, 1, 4, 1, 5]) Nothing
  , testEq "5. no digits"                   (toCode []) Nothing
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
