module BirdCount

export
today : List Integer -> Maybe Integer
today birds = ?today_rhs

export
incrementDayCount : List Integer -> List Integer
incrementDayCount birds = ?incrementDayCount_rhs

export
hasDayWithoutBirds : List Integer -> Bool
hasDayWithoutBirds birds = ?hasDayWithoutBirds_rhs

export
totalBirds : List Integer -> Integer
totalBirds birds = ?totalBirds_rhs

export
busyDays : List Integer -> Integer
busyDays birds = ?busyDays_rhs

export
fixCounts : List Integer -> List Integer
fixCounts birds = ?fixCounts_rhs
