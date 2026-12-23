module BirdCount

export
today : List Integer -> Maybe Integer
today [] = Nothing
today (count :: _) = Just count

export
incrementDayCount : List Integer -> List Integer
incrementDayCount [] = [1]
incrementDayCount (count :: rest) = count + 1 :: rest

export
hasDayWithoutBirds : List Integer -> Bool
hasDayWithoutBirds [] = False
hasDayWithoutBirds (count :: rest) = count == 0 || hasDayWithoutBirds rest

export
totalBirds : List Integer -> Integer
totalBirds [] = 0
totalBirds (count :: rest) = count + totalBirds rest

export
busyDays : List Integer -> Integer
busyDays [] = 0
busyDays (count :: rest) =
  if count >= 5 then 1 + busyDays rest else busyDays rest

export
fixCounts : List Integer -> List Integer
fixCounts [] = []
fixCounts (count :: rest) = count + 1 :: fixCounts rest
