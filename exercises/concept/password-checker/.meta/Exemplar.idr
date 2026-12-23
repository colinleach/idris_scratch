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
checkLength password =
  if length password >= 12 then Right password else Left TooShort

isSymbol : Char -> Bool
isSymbol character = elem character (unpack "!@#$%^&*")

has : (Char -> Bool) -> String -> Bool
has test password = any test (unpack password)

export
checkPassword : String -> Either Rule String
checkPassword password =
  case checkLength password of
    Left rule => Left rule
    Right _ =>
      if not (has isUpper password) then Left NoUppercaseLetter
      else if not (has isLower password) then Left NoLowercaseLetter
      else if not (has isDigit password) then Left NoDigit
      else if not (has isSymbol password) then Left NoSymbol
      else Right password

export
hidePassword : Either Rule String -> Either Rule String
hidePassword (Left rule) = Left rule
hidePassword (Right password) = Right (replicate (length password) '*')

ruleText : Rule -> String
ruleText TooShort = "needs at least 12 characters"
ruleText NoUppercaseLetter = "needs an uppercase letter"
ruleText NoLowercaseLetter = "needs a lowercase letter"
ruleText NoDigit = "needs a digit"
ruleText NoSymbol = "needs a symbol"

export
explainRule : Either Rule String -> Either String String
explainRule (Left rule) = Left (ruleText rule)
explainRule (Right password) = Right password

export
statusMessage : String -> String
statusMessage password =
  case explainRule (hidePassword (checkPassword password)) of
    Left text => "Rejected: \{text}"
    Right hidden => "Accepted: \{hidden}"
