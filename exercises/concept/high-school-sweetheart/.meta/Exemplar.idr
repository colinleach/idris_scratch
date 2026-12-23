module HighSchoolSweetheart

import Data.String

export
firstLetter : String -> String
firstLetter = substr 0 1 . trim

export
initial : String -> String
initial name = name |> firstLetter |> toUpper |> (++ ".")

export
initials : String -> String
initials fullName =
  fullName
    |> words
    |> map initial
    |> unwords

-- A heart with a line of text in the middle, for task 4.
-- The text has to be 15 characters long.
heart : String -> String
heart text =
  "     ******       ******\n"
    ++ "   **      **   **      **\n"
    ++ " **         ** **         **\n"
    ++ "**            *            **\n"
    ++ "**                         **\n"
    ++ "**     \{text}     **\n"
    ++ " **                       **\n"
    ++ "   **                   **\n"
    ++ "     **               **\n"
    ++ "       **           **\n"
    ++ "         **       **\n"
    ++ "           **   **\n"
    ++ "             ***\n"
    ++ "              *"

export
pair : String -> String -> String
pair fullName1 fullName2 =
  heart $ initials fullName1 ++ "  +  " ++ initials fullName2
