module PartyRobot

import Data.String

export
welcome : String -> String
welcome name = ?welcome_rhs

export
happyBirthday : String -> Integer -> String
happyBirthday name age = ?happyBirthday_rhs

export
guestLine : String -> Integer -> String
guestLine name table = ?guestLine_rhs

export
assignTable : String -> Integer -> String -> String -> Integer -> String
assignTable name table seatmate direction distance = ?assignTable_rhs
