module Main

import System
import Tester
import Tester.Runner

import SqueakyClean

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. replace one hyphen"                   (replaceHyphens "user-name") "user_name"
  , testEq "1. replace several hyphens"              (replaceHyphens "-a--b-") "_a__b_"
  , testEq "1. no hyphens to replace"                (replaceHyphens "name 1") "name 1"
  , testEq "1. replace hyphens in an empty string"   (replaceHyphens "") ""
  , testEq "2. remove spaces"                        (removeWhitespace "  user name ") "username"
  , testEq "2. remove tabs and new lines"            (removeWhitespace "user\t\nname\n") "username"
  , testEq "2. no whitespace to remove"              (removeWhitespace "user_name") "user_name"
  , testEq "3. one capital letter"                   (camelToSnake "userName") "user_name"
  , testEq "3. several capital letters"              (camelToSnake "firstUserName") "first_user_name"
  , testEq "3. capital letters next to each other"   (camelToSnake "userID") "user_i_d"
  , testEq "3. capital letter at the start"          (camelToSnake "UserName") "_user_name"
  , testEq "3. no capital letters"                   (camelToSnake "user1") "user1"
  , testEq "4. the letter a is allowed"              (isAllowed 'a') True
  , testEq "4. the letter m is allowed"              (isAllowed 'm') True
  , testEq "4. the letter z is allowed"              (isAllowed 'z') True
  , testEq "4. an underscore is allowed"             (isAllowed '_') True
  , testEq "4. a question mark is allowed"           (isAllowed '?') True
  , testEq "4. a digit is not allowed"               (isAllowed '7') False
  , testEq "4. a capital letter is not allowed"      (isAllowed 'B') False
  , testEq "4. an exclamation mark is not allowed"   (isAllowed '!') False
  , testEq "4. a hyphen is not allowed"              (isAllowed '-') False
  , testEq "4. a space is not allowed"               (isAllowed ' ') False
  , testEq "4. a brace is not allowed"               (isAllowed '{') False
  , testEq "4. a letter with an accent is not allowed" (isAllowed 'é') False
  , testEq "5. clean a name that is clean"           (clean "is_empty?") "is_empty?"
  , testEq "5. clean an empty string"                (clean "") ""
  , testEq "5. clean a name with digits"             (clean "1user2_name3") "user_name"
  , testEq "5. clean a name with everything"         (clean "  a2b Cd-! ") "ab_cd_"
  , testEq "5. clean a name with nothing allowed"    (clean " 42! ") ""
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
