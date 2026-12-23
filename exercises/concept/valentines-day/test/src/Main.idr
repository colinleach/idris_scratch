module Main

import System
import Tester
import Tester.Runner

import ValentinesDay

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare the values of the exercise's types as strings, since
-- those types have no `==` or `show`.
ratingName : Rating -> String
ratingName Good = "Good"
ratingName Unsure = "Unsure"
ratingName Bad = "Bad"

genreName : Genre -> String
genreName Crime = "Crime"
genreName Horror = "Horror"
genreName Romance = "Romance"
genreName Thriller = "Thriller"

cuisineName : Cuisine -> String
cuisineName Korean = "Korean"
cuisineName Turkish = "Turkish"

activityName : Activity -> String
activityName BoardGame = "BoardGame"
activityName Chill = "Chill"
activityName (Movie genre) = "Movie \{genreName genre}"
activityName (Restaurant cuisine) = "Restaurant \{cuisineName cuisine}"
activityName (Walk distance) = "Walk \{show distance}"

testRating : String -> Lazy Rating -> Rating -> Test
testRating description actual expected =
  testEq description (ratingName actual) (ratingName expected)

testActivity : String -> Lazy Activity -> Activity -> Test
testActivity description actual expected =
  testEq description (activityName actual) (activityName expected)

tests : List Test
tests =
  [ testEq "1. answer to a good idea"        (answer Good) "Yes, please!"
  , testEq "1. answer when unsure"           (answer Unsure) "Let me think about it."
  , testEq "1. answer to a bad idea"         (answer Bad) "No, thank you."
  , testRating "2. rate a board game"        (rateActivity BoardGame) Bad
  , testRating "2. rate chilling out"        (rateActivity Chill) Bad
  , testRating "2. rate a crime movie"       (rateActivity (Movie Crime)) Bad
  , testRating "2. rate a horror movie"      (rateActivity (Movie Horror)) Bad
  , testRating "2. rate a romance"           (rateActivity (Movie Romance)) Good
  , testRating "2. rate a thriller"          (rateActivity (Movie Thriller)) Bad
  , testRating "2. rate Korean food"         (rateActivity (Restaurant Korean)) Good
  , testRating "2. rate Turkish food"        (rateActivity (Restaurant Turkish)) Unsure
  , testRating "2. rate a walk of 2 km"      (rateActivity (Walk 2)) Good
  , testRating "2. rate a walk of 3 km"      (rateActivity (Walk 3)) Unsure
  , testRating "2. rate a walk of 4 km"      (rateActivity (Walk 4)) Unsure
  , testRating "2. rate a walk of 5 km"      (rateActivity (Walk 5)) Bad
  , testRating "2. rate a walk of 20 km"     (rateActivity (Walk 20)) Bad
  , testEq "3. describe a board game"        (describeActivity BoardGame) "Play a board game"
  , testEq "3. describe chilling out"        (describeActivity Chill) "Chill out"
  , testEq "3. describe a crime movie"       (describeActivity (Movie Crime)) "Watch a crime movie"
  , testEq "3. describe a horror movie"      (describeActivity (Movie Horror)) "Watch a horror movie"
  , testEq "3. describe a romance"           (describeActivity (Movie Romance)) "Watch a romance movie"
  , testEq "3. describe a thriller"          (describeActivity (Movie Thriller)) "Watch a thriller movie"
  , testEq "3. describe Korean food"         (describeActivity (Restaurant Korean)) "Eat Korean food"
  , testEq "3. describe Turkish food"        (describeActivity (Restaurant Turkish)) "Eat Turkish food"
  , testEq "3. describe a walk"              (describeActivity (Walk 4)) "Walk 4 km"
  , testActivity "4. instead of a board game"  (suggestInstead BoardGame) (Walk 2)
  , testActivity "4. instead of chilling out"  (suggestInstead Chill) (Walk 2)
  , testActivity "4. instead of a thriller"    (suggestInstead (Movie Thriller)) (Movie Romance)
  , testActivity "4. instead of a romance"     (suggestInstead (Movie Romance)) (Movie Romance)
  , testActivity "4. instead of Turkish food"  (suggestInstead (Restaurant Turkish)) (Restaurant Korean)
  , testActivity "4. instead of a walk of 8 km" (suggestInstead (Walk 8)) (Walk 4)
  , testActivity "4. instead of a walk of 7 km" (suggestInstead (Walk 7)) (Walk 3)
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
