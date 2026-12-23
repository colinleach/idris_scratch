module Main

import Data.String
import System
import Tester
import Tester.Runner

import HighSchoolSweetheart

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

heart1 : String
heart1 =
  "     ******       ******\n"
    ++ "   **      **   **      **\n"
    ++ " **         ** **         **\n"
    ++ "**            *            **\n"
    ++ "**                         **\n"
    ++ "**     B. M.  +  R. L.     **\n"
    ++ " **                       **\n"
    ++ "   **                   **\n"
    ++ "     **               **\n"
    ++ "       **           **\n"
    ++ "         **       **\n"
    ++ "           **   **\n"
    ++ "             ***\n"
    ++ "              *"

heart2 : String
heart2 =
  "     ******       ******\n"
    ++ "   **      **   **      **\n"
    ++ " **         ** **         **\n"
    ++ "**            *            **\n"
    ++ "**                         **\n"
    ++ "**     A. B.  +  C. D.     **\n"
    ++ " **                       **\n"
    ++ "   **                   **\n"
    ++ "     **               **\n"
    ++ "       **           **\n"
    ++ "         **       **\n"
    ++ "           **   **\n"
    ++ "             ***\n"
    ++ "              *"

tests : List Test
tests =
  [ testEq "1. first letter of a name"                      (firstLetter "Jane") "J"
  , testEq "1. first letter of a name in small letters"     (firstLetter "robert") "r"
  , testEq "1. first letter of a name with spaces around it" (firstLetter "  Mary ") "M"
  , testEq "2. initial of a name"                           (initial "Robert") "R."
  , testEq "2. initial of a name in small letters"          (initial "jane") "J."
  , testEq "2. initial of a name with spaces around it"     (initial " mary  ") "M."
  , testEq "3. initials of a full name"                     (initials "Lance Green") "L. G."
  , testEq "3. initials of a full name in small letters"    (initials "ada brown") "A. B."
  , testEq "4. the line with the initials"                  (filter (isInfixOf "+") (lines (pair "Blake Miller" "Riley Lewis"))) ["**     B. M.  +  R. L.     **"]
  , testEq "4. one heart"                                   (pair "Blake Miller" "Riley Lewis") heart1
  , testEq "4. another heart"                               (pair "avery bryant" "charlie dixon") heart2
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
