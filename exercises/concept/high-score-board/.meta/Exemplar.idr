module HighScoreBoard

import Data.SortedMap

export
createScoreBoard : SortedMap String Integer
createScoreBoard = fromList [("The Best Ever", 1000000)]

export
addPlayer : String -> Integer -> SortedMap String Integer -> SortedMap String Integer
addPlayer player score board = insert player score board

export
removePlayer : String -> SortedMap String Integer -> SortedMap String Integer
removePlayer player board = delete player board

export
updateScore : String -> Integer -> SortedMap String Integer -> SortedMap String Integer
updateScore player points board = updateExisting (+ points) player board

export
applyMondayBonus : SortedMap String Integer -> SortedMap String Integer
applyMondayBonus board = map (+ 100) board

export
getScore : String -> SortedMap String Integer -> Integer
getScore player board =
  case lookup player board of
    Just score => score
    Nothing => 0

export
countGames : List (String, Integer) -> SortedMap String Integer
countGames games = foldl addGame empty games
  where
    addGame : SortedMap String Integer -> (String, Integer) -> SortedMap String Integer
    addGame board (player, points) =
      insert player (getScore player board + points) board
