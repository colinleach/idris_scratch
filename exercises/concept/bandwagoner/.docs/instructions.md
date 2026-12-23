# Instructions

You are a big sports fan, and you have just discovered basketball.
You keep notes about the teams, their coaches, and the numbers of games they have won and lost.

As you do not have a favorite team yet, you are also working on a way to decide which teams to root for.

These types are already defined for you, at the top of the file:

```idris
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
```

`public export` lets the tests use the constructors and the fields, as well as the types.
Leave these definitions as they are.

`formerPlayer` tells whether the coach used to be a player.
`Coach` and `Team` both have a field `name`, which is not a problem.
Idris chooses by the type of the value, so `name` works after a dot for both of them.

## 1. Create a coach

Define the function `createCoach`, of type `String -> Bool -> Coach`.
It takes the name of a coach, and whether the coach is a former player, and returns the record:

```idris
createCoach "Larry Bird" True -- => MkCoach "Larry Bird" True
```

## 2. Create the stats of a team

Define the function `createStats`, of type `Integer -> Integer -> Stats`.
It takes the number of wins and the number of losses, and returns the record:

```idris
createStats 58 24 -- => MkStats 58 24
```

## 3. Create a team

Define the function `createTeam`, of type `String -> Coach -> Stats -> Team`.
It takes the name of a team, its coach and its stats, and returns the record.

```idris
larryBird : Coach
larryBird = createCoach "Larry Bird" True

pacers : Team
pacers = createTeam "Indiana Pacers" larryBird (createStats 58 24)
```

```idris
pacers.name -- => "Indiana Pacers"
pacers.coach.name -- => "Larry Bird"
pacers.stats.wins -- => 58
```

The examples below use this team.

## 4. Replace the coach

Owners are impatient, and a few bad results often mean a new coach.

Define the function `replaceCoach`, of type `Team -> Coach -> Team`.
It takes a team and its new coach, and returns the team with that coach.
Everything else stays the same.

```idris
newPacers : Team
newPacers = replaceCoach pacers (createCoach "Isiah Thomas" True)
```

```idris
newPacers.coach.name -- => "Isiah Thomas"
newPacers.name -- => "Indiana Pacers"
```

## 5. Add a win

Define the function `addWin`, of type `Team -> Team`.
It takes a team that has just won a game, and returns the team with one more win.
Everything else stays the same.

```idris
(addWin pacers).stats -- => MkStats 59 24
```

## 6. Check for the same team

Sometimes you write down the same team twice, and want to find out.

Define the function `isSameTeam`, of type `Team -> Team -> Bool`.
It takes two teams, and returns `True` if everything about them is the same: the name, both facts about the coach, and both numbers in the stats.
Otherwise, it returns `False`.

```idris
isSameTeam pacers pacers -- => True
isSameTeam pacers newPacers -- => False
```

## 7. Decide whether to root for a team

You have watched many games, and now you have your rules.
You root for a team if at least one of these is true:

- the name of the coach is "Gregg Popovich";
- the coach is a former player;
- the name of the team is "Chicago Bulls";
- the team has won 60 games or more;
- the team has more losses than wins.

Define the function `rootForTeam`, of type `Team -> Bool`.
It takes a team, and returns whether you root for it.

```idris
rootForTeam pacers -- => True
```
