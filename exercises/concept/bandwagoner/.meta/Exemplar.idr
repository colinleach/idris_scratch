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
createCoach name formerPlayer = MkCoach name formerPlayer

export
createStats : Integer -> Integer -> Stats
createStats wins losses = MkStats wins losses

export
createTeam : String -> Coach -> Stats -> Team
createTeam name coach stats = MkTeam name coach stats

export
replaceCoach : Team -> Coach -> Team
replaceCoach team newCoach = { coach := newCoach } team

export
addWin : Team -> Team
addWin team = { stats := newStats } team
  where
    newStats : Stats
    newStats = { wins := team.stats.wins + 1 } team.stats

isSameCoach : Coach -> Coach -> Bool
isSameCoach coach1 coach2 =
  coach1.name == coach2.name && coach1.formerPlayer == coach2.formerPlayer

isSameStats : Stats -> Stats -> Bool
isSameStats stats1 stats2 =
  stats1.wins == stats2.wins && stats1.losses == stats2.losses

export
isSameTeam : Team -> Team -> Bool
isSameTeam team1 team2 =
  team1.name == team2.name
    && isSameCoach team1.coach team2.coach
    && isSameStats team1.stats team2.stats

export
rootForTeam : Team -> Bool
rootForTeam team =
  team.coach.name == "Gregg Popovich"
    || team.coach.formerPlayer
    || team.name == "Chicago Bulls"
    || team.stats.wins >= 60
    || team.stats.losses > team.stats.wins
