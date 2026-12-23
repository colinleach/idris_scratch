module Main

import System
import Tester
import Tester.Runner

import PasswordChecker

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare rules by their names, since the exercise's type has no
-- `==` or `show`.
ruleName : Either Rule String -> Either String String
ruleName (Left TooShort) = Left "TooShort"
ruleName (Left NoUppercaseLetter) = Left "NoUppercaseLetter"
ruleName (Left NoLowercaseLetter) = Left "NoLowercaseLetter"
ruleName (Left NoDigit) = Left "NoDigit"
ruleName (Left NoSymbol) = Left "NoSymbol"
ruleName (Right password) = Right password

testRule : String -> Lazy (Either Rule String) -> Either Rule String -> Test
testRule description actual expected =
  testEq description (ruleName actual) (ruleName expected)

accepted : Either Rule String -> Bool
accepted (Right _) = True
accepted (Left _) = False

tests : List Test
tests =
  [ testRule "1. twelve characters"                 (checkLength "abcdefghijkl") (Right "abcdefghijkl")
  , testRule "1. eleven characters"                 (checkLength "abcdefghijk") (Left TooShort)
  , testRule "1. an empty password"                 (checkLength "") (Left TooShort)
  , testRule "2. a password that follows the rules" (checkPassword "Abcdefghij5#") (Right "Abcdefghij5#")
  , testRule "2. another good password"             (checkPassword "*1aB*1aB*1aB*") (Right "*1aB*1aB*1aB*")
  , testRule "2. too short"                         (checkPassword "Abc5#") (Left TooShort)
  , testRule "2. no uppercase letter"               (checkPassword "abcdefghij5#") (Left NoUppercaseLetter)
  , testRule "2. no lowercase letter"               (checkPassword "ABCDEFGHIJ5#") (Left NoLowercaseLetter)
  , testRule "2. no digit"                          (checkPassword "Abcdefghijk#") (Left NoDigit)
  , testRule "2. no symbol"                         (checkPassword "Abcdefghij55") (Left NoSymbol)
  , testEq "2. every symbol on the list"            (map (\symbol => accepted (checkPassword "Abcdefghij5\{symbol}")) ["!", "@", "#", "$", "%", "^", "&", "*"]) [True, True, True, True, True, True, True, True]
  , testRule "2. a symbol that is not on the list"  (checkPassword "Abcdefghij5?") (Left NoSymbol)
  , testRule "2. several broken rules"              (checkPassword "abcdefghijkl") (Left NoUppercaseLetter)
  , testRule "2. no lowercase letter, digit or symbol" (checkPassword "ABCDEFGHIJKL") (Left NoLowercaseLetter)
  , testRule "2. no digit or symbol"                (checkPassword "Abcdefghijkl") (Left NoDigit)
  , testRule "2. every rule broken"                 (checkPassword "") (Left TooShort)
  , testRule "3. hide a password"                   (hidePassword (Right "Secret")) (Right "******")
  , testRule "3. nothing to hide"                   (hidePassword (Left NoDigit)) (Left NoDigit)
  , testEq "4. explain a short password"            (explainRule (Left TooShort)) (Left "needs at least 12 characters")
  , testEq "4. explain no uppercase letter"         (explainRule (Left NoUppercaseLetter)) (Left "needs an uppercase letter")
  , testEq "4. explain no lowercase letter"         (explainRule (Left NoLowercaseLetter)) (Left "needs a lowercase letter")
  , testEq "4. explain no digit"                    (explainRule (Left NoDigit)) (Left "needs a digit")
  , testEq "4. explain no symbol"                   (explainRule (Left NoSymbol)) (Left "needs a symbol")
  , testEq "4. nothing to explain"                  (explainRule (Right "******")) (Right "******")
  , testEq "5. message for a good password"         (statusMessage "Abcdefghij5#") "Accepted: ************"
  , testEq "5. message for a password without a digit" (statusMessage "Abcdefghijk#") "Rejected: needs a digit"
  , testEq "5. message for a short password"        (statusMessage "Abc5#") "Rejected: needs at least 12 characters"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
