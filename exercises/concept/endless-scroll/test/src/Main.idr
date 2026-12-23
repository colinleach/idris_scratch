module Main

import System
import Tester
import Tester.Runner

import EndlessScroll

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- A scroll with the numbers of a list, which then runs out.
fromNumbers : List Nat -> Scroll
fromNumbers [] = Blank
fromNumbers (number :: rest) = Line number (fromNumbers rest)

-- A scroll without an end.
countFrom : Nat -> Scroll
countFrom n = Line n (countFrom (n + 1))

-- Stops the program if somebody works it out.
notNeeded : () -> Nat
notNeeded () = assert_total (idris_crash "The number from the tables was worked out, but it was not needed.")

tests : List Test
tests =
  [ testEq "1. a scroll that shows a number"        (showing 60 (fromNumbers [7, 9, 4])) 7
  , testEq "1. a blank scroll"                      (showing 60 Blank) 60
  , testEq "1. the tables are used only if needed"  (showing (notNeeded ()) (fromNumbers [5])) 5
  , testEq "2. no turns"                            (lineAfter 0 (fromNumbers [7, 9, 4])) (Just 7)
  , testEq "2. two turns"                           (lineAfter 2 (fromNumbers [7, 9, 4])) (Just 4)
  , testEq "2. more turns than lines"               (lineAfter 3 (fromNumbers [7, 9, 4])) Nothing
  , testEq "2. many turns on a scroll without an end" (lineAfter 5000 (countFrom 1)) (Just 5001)
  , testEq "3. three pegs"                          (firstNumbers 7 (pegged [3, 1, 2])) [3, 1, 2, 3, 1, 2, 3]
  , testEq "3. one peg"                             (firstNumbers 3 (pegged [8])) [8, 8, 8]
  , testEq "3. no pegs"                             (firstNumbers 4 (pegged [])) []
  , testEq "4. two scrolls that run out"            (firstNumbers 5 (summed (fromNumbers [1, 2, 3]) (fromNumbers [10, 20]))) [11, 22]
  , testEq "4. two scrolls without an end"          (firstNumbers 4 (summed (countFrom 1) (countFrom 10))) [11, 13, 15, 17]
  , testEq "4. only one scroll runs out"            (firstNumbers 9 (summed (countFrom 1) (fromNumbers [10, 20, 30]))) [11, 22, 33]
  , testEq "5. the second number is large enough"   (turnsUntil 25 (fromNumbers [7, 30, 4])) (Just 1)
  , testEq "5. the first number is large enough"    (turnsUntil 5 (fromNumbers [7, 30, 4])) (Just 0)
  , testEq "5. no number is large enough"           (turnsUntil 30 (fromNumbers [7, 30])) Nothing
  , testEq "5. a scroll without an end"             (turnsUntil 100 (countFrom 1)) (Just 100)
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
