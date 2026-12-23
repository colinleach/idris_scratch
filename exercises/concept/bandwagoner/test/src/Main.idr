module Main

import System
import Tester
import Tester.Runner

import Bandwagoner

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The tests compare records as strings, since the exercise's types have no
-- `==` or `show`.
coachText : Coach -> String
coachText (MkCoach name formerPlayer) = "MkCoach \{show name} \{show formerPlayer}"

statsText : Stats -> String
statsText (MkStats wins losses) = "MkStats \{show wins} \{show losses}"

teamText : Team -> String
teamText (MkTeam name coach stats) =
  "MkTeam \{show name} (\{coachText coach}) (\{statsText stats})"

testTeam : String -> Lazy Team -> Team -> Test
testTeam description actual expected =
  testEq description (teamText actual) (teamText expected)

pacers : Team
pacers = MkTeam "Indiana Pacers" (MkCoach "Larry Bird" True) (MkStats 58 24)

lakers : Team
lakers = MkTeam "LA Lakers" (MkCoach "Del Harris" False) (MkStats 59 23)

tests : List Test
tests =
  [ testEq "1. coach who was a player"      (coachText (createCoach "Steve Kerr" True)) (coachText (MkCoach "Steve Kerr" True))
  , testEq "1. coach who was not a player"  (coachText (createCoach "Erik Spoelstra" False)) (coachText (MkCoach "Erik Spoelstra" False))
  , testEq "2. stats of a good season"      (statsText (createStats 55 27)) (statsText (MkStats 55 27))
  , testEq "2. stats before the season"     (statsText (createStats 0 0)) (statsText (MkStats 0 0))
  , testTeam "3. create the Indiana Pacers" (createTeam "Indiana Pacers" (MkCoach "Larry Bird" True) (MkStats 58 24)) pacers
  , testTeam "3. create the LA Lakers"      (createTeam "LA Lakers" (MkCoach "Del Harris" False) (MkStats 59 23)) lakers
  , testTeam "4. replace the coach"
      (replaceCoach pacers (MkCoach "Isiah Thomas" True))
      (MkTeam "Indiana Pacers" (MkCoach "Isiah Thomas" True) (MkStats 58 24))
  , testTeam "4. replace the coach by one who was not a player"
      (replaceCoach lakers (MkCoach "Frank Vogel" False))
      (MkTeam "LA Lakers" (MkCoach "Frank Vogel" False) (MkStats 59 23))
  , testTeam "5. add a win"
      (addWin pacers)
      (MkTeam "Indiana Pacers" (MkCoach "Larry Bird" True) (MkStats 59 24))
  , testTeam "5. add two wins"
      (addWin (addWin lakers))
      (MkTeam "LA Lakers" (MkCoach "Del Harris" False) (MkStats 61 23))
  , testEq "6. same team"
      (isSameTeam pacers (MkTeam "Indiana Pacers" (MkCoach "Larry Bird" True) (MkStats 58 24)))
      True
  , testEq "6. different teams"                  (isSameTeam pacers lakers) False
  , testEq "6. different team names"             (isSameTeam pacers ({ name := "Pacers" } pacers)) False
  , testEq "6. different coach names"            (isSameTeam pacers ({ coach := MkCoach "Isiah Thomas" True } pacers)) False
  , testEq "6. coaches with different careers"   (isSameTeam pacers ({ coach := MkCoach "Larry Bird" False } pacers)) False
  , testEq "6. different numbers of wins"        (isSameTeam pacers ({ stats := MkStats 57 24 } pacers)) False
  , testEq "6. different numbers of losses"      (isSameTeam pacers ({ stats := MkStats 58 25 } pacers)) False
  , testEq "7. favorite coach"                   (rootForTeam (MkTeam "San Antonio Spurs" (MkCoach "Gregg Popovich" False) (MkStats 56 26))) True
  , testEq "7. coach who was a player"           (rootForTeam pacers) True
  , testEq "7. favorite team"                    (rootForTeam ({ name := "Chicago Bulls" } lakers)) True
  , testEq "7. team with 60 wins"                (rootForTeam ({ stats := MkStats 60 22 } lakers)) True
  , testEq "7. team with more losses than wins"  (rootForTeam ({ stats := MkStats 40 42 } lakers)) True
  , testEq "7. team with 59 wins"                (rootForTeam lakers) False
  , testEq "7. team with as many losses as wins" (rootForTeam ({ stats := MkStats 41 41 } lakers)) False
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
