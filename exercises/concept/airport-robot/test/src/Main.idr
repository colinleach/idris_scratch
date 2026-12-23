module Main

import System
import Tester
import Tester.Runner

import AirportRobot

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- A language that somebody else has added to the robot.
data Swedish = MkSwedish

Greeter Swedish where
  languageName _ = "Swedish"
  greet _ visitor = "Hej \{visitor}!"

flora : Passport
flora = MkPassport "Flora" 1207

dietrich : Passport
dietrich = MkPassport "Dietrich" 3381

tests : List Test
tests =
  [ testEq "1. say hello in a language of another developer" (sayHello MkSwedish "Astrid") "I can speak Swedish: Hej Astrid!"
  , testEq "1. say hello to another visitor"    (sayHello MkSwedish "Nils") "I can speak Swedish: Hej Nils!"
  , testEq "2. name of the Italian language"    (languageName MkItalian) "Italian"
  , testEq "2. greet in Italian"                (greet MkItalian "Flora") "Ciao Flora!"
  , testEq "2. say hello in Italian"            (sayHello MkItalian "Marco") "I can speak Italian: Ciao Marco!"
  , testEq "2. say goodbye to an Italian visitor" (sayGoodbye MkItalian "Flora") "Goodbye Flora!"
  , testEq "3. name of the Portuguese language" (languageName MkPortuguese) "Portuguese"
  , testEq "3. greet in Portuguese"             (greet MkPortuguese "Ana") "Olá Ana!"
  , testEq "3. say hello in Portuguese"         (sayHello MkPortuguese "Rui") "I can speak Portuguese: Olá Rui!"
  , testEq "4. say hello in German"             (sayHello MkGerman "Dietrich") "I can speak German: Hallo Dietrich!"
  , testEq "4. say goodbye in German"           (sayGoodbye MkGerman "Dietrich") "Tschüss Dietrich!"
  , testEq "4. say goodbye to another visitor"  (sayGoodbye MkGerman "Heidi") "Tschüss Heidi!"
  , testEq "5. show a passport"                 (show flora) "Flora (passport 1207)"
  , testEq "5. show a list of passports"        (show [flora, dietrich]) "[Flora (passport 1207), Dietrich (passport 3381)]"
  , testEq "6. the same passport"               (flora == flora) True
  , testEq "6. the same passport with another spelling" (dietrich == MkPassport "DIETRICH" 3381) True
  , testEq "6. two passports"                   (flora == dietrich) False
  , testEq "6. two visitors with the same name" (flora == MkPassport "Flora" 5542) False
  , testEq "6. different passports"             (flora /= dietrich) True
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
