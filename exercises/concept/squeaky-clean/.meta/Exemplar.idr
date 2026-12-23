module SqueakyClean

export
replaceHyphens : String -> String
replaceHyphens name = pack (map replace (unpack name))
  where
    replace : Char -> Char
    replace '-' = '_'
    replace character = character

export
removeWhitespace : String -> String
removeWhitespace name =
  pack (filter (\character => not (isSpace character)) (unpack name))

snake : Char -> String
snake character =
  if isUpper character
    then pack ['_', toLower character]
    else pack [character]

export
camelToSnake : String -> String
camelToSnake name = concat (map snake (unpack name))

export
isAllowed : Char -> Bool
isAllowed '_' = True
isAllowed '?' = True
isAllowed character = isLower character

export
clean : String -> String
clean name =
  let
    joined = removeWhitespace name
    snakeCase = camelToSnake (replaceHyphens joined)
  in pack (filter isAllowed (unpack snakeCase))
