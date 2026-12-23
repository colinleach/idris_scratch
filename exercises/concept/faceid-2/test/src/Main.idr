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
  sneakIn = enter (Oval, Green) (Oval, Blue)

shapes : List Shape
shapes = [Oval, Round, Square]

tests : List Test
tests =
  [ testEq "1. an oval face"                (map (\shape => saysYes (decEq Oval shape)) shapes) [True, False, False]
  , testEq "1. a round face"                (map (\shape => saysYes (decEq Round shape)) shapes) [False, True, False]
  , testEq "1. a square face"               (map (\shape => saysYes (decEq Square shape)) shapes) [False, False, True]
  , testEq "2. the same face"               (areSameFace (Oval, Green) (Oval, Green)) True
  , testEq "2. faces with other eyes"       (areSameFace (Oval, Green) (Oval, Blue)) False
  , testEq "2. faces of another shape"      (areSameFace (Round, Blue) (Square, Blue)) False
  , testEq "2. entirely different faces"    (areSameFace (Oval, Green) (Square, Blue)) False
  , testEq "3. the right face"              (tryToEnter (Square, Blue) (Square, Blue)) "Welcome!"
  , testEq "3. the wrong shape"             (tryToEnter (Square, Blue) (Oval, Blue)) "The shape is wrong."
  , testEq "3. the wrong eyes"              (tryToEnter (Square, Blue) (Square, Green)) "The eyes are wrong."
  , testEq "3. everything is wrong"         (tryToEnter (Square, Blue) (Oval, Green)) "The shape is wrong."
  , testEq "4. the right code"              (checkCode [3, 1, 4, 1] [3, 1, 4, 1]) "Welcome!"
  , testEq "4. the wrong code"              (checkCode [3, 1, 4, 1] [3, 1, 4, 2]) "The code is wrong."
  , testEq "4. only three digits"           (checkCode [3, 1, 4, 1] [3, 1, 4]) "A code has 4 digits."
  , testEq "4. five digits"                 (checkCode [3, 1, 4, 1] [3, 1, 4, 1, 5]) "A code has 4 digits."
  , testEq "4. no digits"                   (checkCode [3, 1, 4, 1] []) "A code has 4 digits."
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
