module Main

import System
import Tester
import Tester.Runner

import Data.Vect
import ArbitersDoor

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The compiler has already checked each proof when a test runs.
-- What is left to find out is whether the proof is still a hole.
%noinline
accept : a -> Bool
accept _ = True

testProof : String -> Lazy a -> Test
testProof description proof' = testEq description (accept (force proof')) True

shelf : Vect 3 String
shelf = ["dial", "prism", "gear"]

tests : List Test
tests =
  [ testProof "1. the first numeral is 144"       firstNumeral
  , testProof "2. turn a sun twice"               (turnTwice Sun)
  , testProof "2. turn a moon twice"              (turnTwice Moon)
  , testProof "3. the same thing has the same weight" (sameWeight (+ 1) firstNumeral)
  , testProof "4. follow a trail"                 (followTrail firstNumeral firstNumeral)
  , testProof "5. no marks"                       (countMarks 0 'x')
  , testProof "5. five marks"                     (countMarks 5 'x')
  , testEq "6. relabel a shelf"                   (relabel (the (3 = 3) Refl) shelf) ["dial", "prism", "gear"]
  , testEq "6. relabel a shelf with another proof" (relabel (countMarks 3 'x') (the (Vect (length (marks 3 'x')) String) shelf)) ["dial", "prism", "gear"]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
