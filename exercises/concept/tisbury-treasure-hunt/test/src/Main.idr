module Main

import System
import Tester
import Tester.Runner

import TisburyTreasureHunt

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. coordinate of Scrimshaw Whale's Tooth"
      (getCoordinate ("Scrimshaw Whale's Tooth", "2A"))
      "2A"
  , testEq "1. coordinate of Brass Spyglass"
      (getCoordinate ("Brass Spyglass", "4B"))
      "4B"
  , testEq "1. coordinate of Vintage Pirate Hat"
      (getCoordinate ("Vintage Pirate Hat", "7E"))
      "7E"
  , testEq "2. convert 2A"
      (convertCoordinate "2A")
      ("2", "A")
  , testEq "2. convert 4B"
      (convertCoordinate "4B")
      ("4", "B")
  , testEq "2. convert 8C"
      (convertCoordinate "8C")
      ("8", "C")
  , testEq "3. Model Ship in Large Bottle matches Harbor Managers Office"
      (compareEntries ("Model Ship in Large Bottle", "8A") ("Harbor Managers Office", ("8", "A"), "Purple"))
      True
  , testEq "3. Robot Parrot matches Seaside Cottages"
      (compareEntries ("Robot Parrot", "1C") ("Seaside Cottages", ("1", "C"), "Blue"))
      True
  , testEq "3. Brass Spyglass does not match Seaside Cottages"
      (compareEntries ("Brass Spyglass", "4B") ("Seaside Cottages", ("1", "C"), "Blue"))
      False
  , testEq "3. Crystal Crab does not match Tangled Seaweed Patch"
      (compareEntries ("Crystal Crab", "6A") ("Tangled Seaweed Patch", ("6", "D"), "Orange"))
      False
  , testEq "3. Angry Monkey Figurine does not match Abandoned Lighthouse"
      (compareEntries ("Angry Monkey Figurine", "5B") ("Abandoned Lighthouse", ("4", "B"), "Blue"))
      False
  , testEq "3. Amethyst Octopus does not match Seaside Cottages"
      (compareEntries ("Amethyst Octopus", "1F") ("Seaside Cottages", ("1", "C"), "Blue"))
      False
  , testEq "4. combine Brass Spyglass with Abandoned Lighthouse"
      (combineEntries ("Brass Spyglass", "4B") ("Abandoned Lighthouse", ("4", "B"), "Blue"))
      ("4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass")
  , testEq "4. combine Amethyst Octopus with Aqua Lagoon"
      (combineEntries ("Amethyst Octopus", "1F") ("Aqua Lagoon (Island of Mystery)", ("1", "F"), "Yellow"))
      ("1F", "Aqua Lagoon (Island of Mystery)", "Yellow", "Amethyst Octopus")
  , testEq "4. combine Crystal Crab with Old Schooner"
      (combineEntries ("Crystal Crab", "6A") ("Old Schooner", ("6", "A"), "Purple"))
      ("6A", "Old Schooner", "Purple", "Crystal Crab")
  , testEq "4. Brass Spyglass does not combine with Deserted Docks"
      (combineEntries ("Brass Spyglass", "4B") ("Deserted Docks", ("2", "A"), "Blue"))
      ("", "", "", "")
  , testEq "4. Model Ship in Large Bottle does not combine with Foggy Seacave"
      (combineEntries ("Model Ship in Large Bottle", "8A") ("Foggy Seacave", ("8", "C"), "Purple"))
      ("", "", "", "")
  , testEq "5. clue with no steps"
      (followClue (0, 0))
      "Dig here"
  , testEq "5. clue with steps to the east"
      (followClue (12, 0))
      "Follow the beach"
  , testEq "5. clue with steps to the west"
      (followClue (-3, 0))
      "Follow the beach"
  , testEq "5. clue with steps to the north"
      (followClue (0, 7))
      "Follow the river"
  , testEq "5. clue with steps to the south"
      (followClue (0, -7))
      "Follow the river"
  , testEq "5. clue with steps in both directions"
      (followClue (4, -2))
      "Cross the hills"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
