module HighScoreBoard

import Data.SortedMap

export
createScoreBoard : SortedMap String Integer
createScoreBoard = ?createScoreBoard_rhs

export
addPlayer : String -> Integer -> SortedMap String Integer -> SortedMap String Integer
addPlayer player score board = ?addPlayer_rhs

export
removePlayer : String -> SortedMap String Integer -> SortedMap String Integer
removePlayer player board = ?removePlayer_rhs

export
updateScore : String -> Integer -> SortedMap String Integer -> SortedMap String Integer
updateScore player points board = ?updateScore_rhs

export
applyMondayBonus : SortedMap String Integer -> SortedMap String Integer
applyMondayBonus board = ?applyMondayBonus_rhs

export
getScore : String -> SortedMap String Integer -> Integer
getScore player board = ?getScore_rhs

export
countGames : List (String, Integer) -> SortedMap String Integer
countGames games = ?countGames_rhs
