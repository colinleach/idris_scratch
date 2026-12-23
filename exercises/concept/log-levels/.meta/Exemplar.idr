module LogLevels

import Data.String

export
logLevel : String -> String
logLevel line =
  if isPrefixOf "[INFO]" line then "INFO"
  else if isPrefixOf "[WARNING]" line then "WARNING"
  else "ERROR"

-- The part of a string from a position, counted from 0, to the end.
from : Nat -> String -> String
from start text = substr start (length text) text

export
message : String -> String
message line = trim (from (length (logLevel line) + 3) line)

export
reformat : String -> String
reformat line = message line ++ " (" ++ toLower (logLevel line) ++ ")"

levelNumber : String -> String
levelNumber level =
  if level == "INFO" then "1"
  else if level == "WARNING" then "2"
  else "3"

export
shortFormat : String -> String
shortFormat line = levelNumber (logLevel line) ++ ":" ++ message line

shortLevel : String -> String
shortLevel shortLine =
  if isPrefixOf "1" shortLine then "INFO"
  else if isPrefixOf "2" shortLine then "WARNING"
  else "ERROR"

export
longFormat : String -> String
longFormat shortLine = "[" ++ shortLevel shortLine ++ "]: " ++ from 2 shortLine
