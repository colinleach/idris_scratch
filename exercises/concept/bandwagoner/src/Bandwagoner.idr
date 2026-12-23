module Bandwagoner

public export
record Coach where
  constructor MkCoach
  name : String
  formerPlayer : Bool

public export
record Stats where
  constructor MkStats
  wins : Integer
  losses : Integer

public export
record Team where
  constructor MkTeam
  name : String
  coach : Coach
  stats : Stats

export
createCoach : String -> Bool -> Coach
createCoach name formerPlayer = ?createCoach_rhs

export
createStats : Integer -> Integer -> Stats
createStats wins losses = ?createStats_rhs

export
createTeam : String -> Coach -> Stats -> Team
createTeam name coach stats = ?createTeam_rhs

export
replaceCoach : Team -> Coach -> Team
replaceCoach team newCoach = ?replaceCoach_rhs

export
addWin : Team -> Team
addWin team = ?addWin_rhs

export
isSameTeam : Team -> Team -> Bool
isSameTeam team1 team2 = ?isSameTeam_rhs

export
rootForTeam : Team -> Bool
rootForTeam team = ?rootForTeam_rhs
