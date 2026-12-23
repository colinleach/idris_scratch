module PartyRobot

import Data.String

export
welcome : String -> String
welcome name = "Welcome to my party, \{name}!"

export
happyBirthday : String -> Integer -> String
happyBirthday name age =
  "Happy birthday \{name}! You are now \{show age} years old!"

export
guestLine : String -> Integer -> String
guestLine name table = "\{padRight 12 ' ' name}|\{padLeft 4 ' ' (show table)}"

export
assignTable : String -> Integer -> String -> String -> Integer -> String
assignTable name table seatmate direction distance =
  "\{welcome name}\n"
    ++ "You have been assigned to table \{padLeft 3 '0' (show table)}. "
    ++ "Your table is \{direction}, exactly \{show distance} meters from here.\n"
    ++ "You will be sitting next to \{seatmate}."
