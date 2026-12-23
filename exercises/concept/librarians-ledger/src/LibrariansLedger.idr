module LibrariansLedger

export
balance : Integer -> List Integer -> Integer
balance opening entries = ?balance_rhs

export
protectedBalance : Integer -> List Integer -> Integer
protectedBalance opening entries = ?protectedBalance_rhs

export
largestEntry : List Integer -> Maybe Integer
largestEntry entries = ?largestEntry_rhs

export
highestBalance : Integer -> List Integer -> Integer
highestBalance opening entries = ?highestBalance_rhs

export
runningBalance : Integer -> List Integer -> List Integer
runningBalance opening entries = ?runningBalance_rhs
