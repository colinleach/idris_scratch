module LibrariansLedger

export
balance : Integer -> List Integer -> Integer
balance opening entries = foldl (+) opening entries

export
protectedBalance : Integer -> List Integer -> Integer
protectedBalance opening entries =
  foldl (\current, entry => max 0 (current + entry)) opening entries

export
largestEntry : List Integer -> Maybe Integer
largestEntry [] = Nothing
largestEntry (first :: rest) = Just (foldl max first rest)

export
highestBalance : Integer -> List Integer -> Integer
highestBalance opening entries = snd (foldl step (opening, opening) entries)
  where
    step : (Integer, Integer) -> Integer -> (Integer, Integer)
    step (current, highest) entry =
      (current + entry, max highest (current + entry))

export
runningBalance : Integer -> List Integer -> List Integer
runningBalance opening entries = reverse (snd (foldl step (opening, []) entries))
  where
    step : (Integer, List Integer) -> Integer -> (Integer, List Integer)
    step (current, balances) entry =
      (current + entry, current + entry :: balances)
