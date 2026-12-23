# Instructions

You look after the high scores for the most popular game in your local arcade hall.

The board is a map: the keys are the names of the players, and the values are their scores.
The examples below use this one:

```idris
board : SortedMap String Integer
board = fromList [("Dave", 300), ("Amil", 500)]
```

They use `kvList` to show what is on a board.

## 1. Create a new board

A new board already has one entry, so that there is a score to beat.

Define `createScoreBoard`, of type `SortedMap String Integer`.
It is a board with the player `"The Best Ever"`, whose score is 1000000.

```idris
kvList createScoreBoard -- => [("The Best Ever", 1000000)]
```

## 2. Add a player

Define the function `addPlayer`, of type `String -> Integer -> SortedMap String Integer -> SortedMap String Integer`.
It takes the name of a player, a score and a board.
It returns the board with the new player on it.

```idris
kvList (addPlayer "Kay" 120 board) -- => [("Amil", 500), ("Dave", 300), ("Kay", 120)]
```

## 3. Remove a player

Players who break the rules of the arcade hall are removed from the board.

Define the function `removePlayer`, of type `String -> SortedMap String Integer -> SortedMap String Integer`.
It takes the name of a player and a board, and returns the board without this player.
If the player is not on the board, it returns the board as it was.

```idris
kvList (removePlayer "Dave" board) -- => [("Amil", 500)]
kvList (removePlayer "Kay" board) -- => [("Amil", 500), ("Dave", 300)]
```

## 4. Increase a score

When a player finishes another game, the points are added to the score on the board.

Define the function `updateScore`, of type `String -> Integer -> SortedMap String Integer -> SortedMap String Integer`.
It takes the name of a player, the number of points to add, and a board.
It returns the board with the new score.
If the player is not on the board, it returns the board as it was.

```idris
kvList (updateScore "Dave" 50 board) -- => [("Amil", 500), ("Dave", 350)]
kvList (updateScore "Kay" 50 board) -- => [("Amil", 500), ("Dave", 300)]
```

## 5. Give the Monday bonus

On Mondays, the arcade hall is nearly empty.
To thank those who come, every player on the board gets 100 more points at the end of the day.

Define the function `applyMondayBonus`, of type `SortedMap String Integer -> SortedMap String Integer`.
It takes a board, and returns it with the bonus added to every score.

```idris
kvList (applyMondayBonus board) -- => [("Amil", 600), ("Dave", 400)]
```

## 6. Look up a score

Define the function `getScore`, of type `String -> SortedMap String Integer -> Integer`.
It takes the name of a player and a board, and returns the player's score.
If the player is not on the board, it returns 0.

```idris
getScore "Amil" board -- => 500
getScore "Kay" board -- => 0
```

## 7. Count the games of a day

The machine prints a list of all the games of a day, with the name of the player and the points.
Most players play more than once.

Define the function `countGames`, of type `List (String, Integer) -> SortedMap String Integer`.
It takes the list of games, and returns a board with everybody who played.
The score of each player is the sum of the points in all of their games.

```idris
kvList (countGames [("Rose", 40), ("Amil", 25), ("Rose", 5)]) -- => [("Amil", 25), ("Rose", 45)]
```
