module CaptainsLog

import Data.List
import System.Random

export
randomPlanetClass : IO Char
randomPlanetClass = ?randomPlanetClass_rhs

export
randomRegistryNumber : IO String
randomRegistryNumber = ?randomRegistryNumber_rhs

export
randomStardate : IO Double
randomStardate = ?randomStardate_rhs

export
randomRoundedStardate : IO Double
randomRoundedStardate = ?randomRoundedStardate_rhs

export
randomLogEntry : IO String
randomLogEntry = ?randomLogEntry_rhs

export
pickStarship : List String -> IO (Maybe String)
pickStarship starships = ?pickStarship_rhs
