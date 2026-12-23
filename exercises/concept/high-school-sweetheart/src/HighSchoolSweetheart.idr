module HighSchoolSweetheart

import Data.String

export
firstLetter : String -> String
firstLetter name = ?firstLetter_rhs

export
initial : String -> String
initial name = ?initial_rhs

export
initials : String -> String
initials fullName = ?initials_rhs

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
pair fullName1 fullName2 = ?pair_rhs
