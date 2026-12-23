module CaptainsLog

import Data.List
import System.Random

export
randomPlanetClass : IO Char
randomPlanetClass = rndSelect ['D', 'H', 'J', 'K', 'L', 'M', 'N', 'R', 'T', 'Y']

export
randomRegistryNumber : IO String
randomRegistryNumber = do
  number <- randomRIO (the Int32 1000, 9999)
  pure "NCC-\{show number}"

export
randomStardate : IO Double
randomStardate = randomRIO (41000.0, 42000.0)

export
randomRoundedStardate : IO Double
randomRoundedStardate = do
  tenths <- randomRIO (the Int32 410000, 420000)
  pure (cast tenths / 10)

export
randomLogEntry : IO String
randomLogEntry = do
  stardate <- randomRoundedStardate
  starship <- randomRegistryNumber
  planet <- randomPlanetClass
  pure "Stardate \{show stardate}: met \{starship} at a class \{pack [planet]} planet."

export
pickStarship : List String -> IO (Maybe String)
pickStarship [] = pure Nothing
pickStarship starships = do
  position <- randomRIO (the Int32 0, cast (length starships) - 1)
  pure (head' (drop (cast position) starships))
