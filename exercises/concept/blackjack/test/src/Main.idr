module Main

import System
import Tester
import Tester.Runner

import Blackjack

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. value of ace"                (cardValue "ace") 11
  , testEq "1. value of two"                (cardValue "two") 2
  , testEq "1. value of three"              (cardValue "three") 3
  , testEq "1. value of four"               (cardValue "four") 4
  , testEq "1. value of five"               (cardValue "five") 5
  , testEq "1. value of six"                (cardValue "six") 6
  , testEq "1. value of seven"              (cardValue "seven") 7
  , testEq "1. value of eight"              (cardValue "eight") 8
  , testEq "1. value of nine"               (cardValue "nine") 9
  , testEq "1. value of ten"                (cardValue "ten") 10
  , testEq "1. value of jack"               (cardValue "jack") 10
  , testEq "1. value of queen"              (cardValue "queen") 10
  , testEq "1. value of king"               (cardValue "king") 10
  , testEq "1. value of an unknown card"    (cardValue "joker") 0
  , testEq "2. name of a hand worth 22"     (handName 22) "pair of aces"
  , testEq "2. name of a hand worth 21"     (handName 21) "blackjack"
  , testEq "2. name of a hand worth 20"     (handName 20) "strong"
  , testEq "2. name of a hand worth 17"     (handName 17) "strong"
  , testEq "2. name of a hand worth 16"     (handName 16) "medium"
  , testEq "2. name of a hand worth 12"     (handName 12) "medium"
  , testEq "2. name of a hand worth 11"     (handName 11) "weak"
  , testEq "2. name of a hand worth 4"      (handName 4) "weak"
  , testEq "3. pair of aces"                (firstTurn "ace" "ace" "jack") "P"
  , testEq "3. pair of aces against an ace" (firstTurn "ace" "ace" "ace") "P"
  , testEq "3. blackjack against a five"    (firstTurn "ace" "king" "five") "W"
  , testEq "3. blackjack against a nine"    (firstTurn "queen" "ace" "nine") "W"
  , testEq "3. blackjack against a ten"     (firstTurn "ace" "ten" "ten") "S"
  , testEq "3. blackjack against a king"    (firstTurn "ace" "jack" "king") "S"
  , testEq "3. blackjack against an ace"    (firstTurn "king" "ace" "ace") "S"
  , testEq "3. twenty against an ace"       (firstTurn "ten" "king" "ace") "S"
  , testEq "3. seventeen against a nine"    (firstTurn "ten" "seven" "nine") "S"
  , testEq "3. ace and six against a two"   (firstTurn "ace" "six" "two") "S"
  , testEq "3. sixteen against a six"       (firstTurn "ten" "six" "six") "S"
  , testEq "3. sixteen against a seven"     (firstTurn "ten" "six" "seven") "H"
  , testEq "3. twelve against a two"        (firstTurn "ten" "two" "two") "S"
  , testEq "3. twelve against an ace"       (firstTurn "eight" "four" "ace") "H"
  , testEq "3. fifteen against an ace"      (firstTurn "five" "queen" "ace") "H"
  , testEq "3. eleven against a six"        (firstTurn "eight" "three" "six") "H"
  , testEq "3. eleven against an ace"       (firstTurn "five" "six" "ace") "H"
  , testEq "3. four against a five"         (firstTurn "two" "two" "five") "H"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
