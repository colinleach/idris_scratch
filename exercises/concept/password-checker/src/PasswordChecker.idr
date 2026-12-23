module PasswordChecker

import Data.String

public export
data Rule
  = TooShort
  | NoUppercaseLetter
  | NoLowercaseLetter
  | NoDigit
  | NoSymbol

export
checkLength : String -> Either Rule String
checkLength password = ?checkLength_rhs

export
checkPassword : String -> Either Rule String
checkPassword password = ?checkPassword_rhs

export
hidePassword : Either Rule String -> Either Rule String
hidePassword result = ?hidePassword_rhs

export
explainRule : Either Rule String -> Either String String
explainRule result = ?explainRule_rhs

export
statusMessage : String -> String
statusMessage password = ?statusMessage_rhs
