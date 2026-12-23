# Instructions

Go is an old board game for two players, who take turns to place a black or a white stone on a point of the board.
You are writing the part of a program that applies the rules to a turn.

These types are already defined for you, at the top of the file:

```idris
public export
data Player = Black | White

public export
record Game where
  constructor MkGame
  capturedByBlack : Nat
  capturedByWhite : Nat
  player : Player
  error : String
```

`public export` lets the tests use the constructors and the fields, as well as the types.
Leave these definitions as they are.

- `capturedByBlack` and `capturedByWhite` count the stones that each player has taken from the other.
- `player` is the one whose turn it is.
- `error` says what was wrong with the last turn, and is `""` if nothing was.

A rule is a function of type `Game -> Either String Game`.
If the turn is allowed, it returns the game, which it may have changed.
Otherwise, it returns a message.

You do not have to know how the rules work, since they are arguments of your functions.
The examples below use these:

```idris
start : Game
start = MkGame 0 0 Black ""

allowed : Game -> Either String Game
allowed game = Right game

koRule : Game -> Either String Game
koRule _ = Left "this repeats an earlier position"

captureOne : Game -> Game
captureOne game = { capturedByBlack := game.capturedByBlack + 1 } game
```

## 1. Look into the bowl

You do have to write one rule yourself.
Each player has a bowl of stones, and cannot place one if the bowl is empty.

Define the function `bowlRule`, of type `Nat -> Game -> Either String Game`.
It takes the number of stones in the player's bowl, and the game.
If there are no stones, it returns the message `"no stones left"`, and otherwise the game as it is.

```idris
bowlRule 12 start -- => Right (MkGame 0 0 Black "")
bowlRule 0 start -- => Left "no stones left"
```

## 2. Apply two rules

Define the function `bothRules`, whose type is in the stub.
It takes two rules and a game.
It applies the first rule to the game, and the second to the game that the first one returns.
If a rule is broken, the result is its message, and no further rule is applied.

```idris
bothRules allowed allowed start -- => Right (MkGame 0 0 Black "")
bothRules allowed koRule start -- => Left "this repeats an earlier position"
```

## 3. Apply all the rules

Define the function `applyRules`, whose type is in the stub.
It takes four functions and a game, and applies the functions one after another:

1. `pointRule` checks that there is no stone on the point yet;
2. `capture` removes the stones that are captured, which cannot fail, so its result is just a `Game`;
3. `libertyRule` checks that the new stone would not be captured itself;
4. `koRule` checks that the turn does not repeat an earlier position.

Each of them gets the game that the one before it returned.
If a rule is broken, the result is its message.
Otherwise, it is the game after all four, and it is the other player's turn.

```idris
applyRules allowed captureOne allowed allowed start -- => Right (MkGame 1 0 White "")
applyRules allowed captureOne allowed koRule start -- => Left "this repeats an earlier position"
```

## 4. Report an error

Define the function `playTurn`, of type `(Game -> Either String Game) -> Game -> Game`.
It takes a function for a whole turn, and a game.
If the turn is allowed, it returns the game after the turn.
Otherwise, it returns the game as it was before the turn, with the message in the field `error`.

```idris
playTurn (applyRules allowed captureOne allowed allowed) start -- => MkGame 1 0 White ""
playTurn (applyRules allowed captureOne allowed koRule) start -- => MkGame 0 0 Black "this repeats an earlier position"
```

## 5. Replay a game

You want to check games that others have written down.

Define the function `playAll`, of type `List (Game -> Either String Game) -> Game -> Either String Game`.
It takes a list with a function for each turn, and a game.
It plays all the turns, one after another, and returns the game after the last one.
If one of the turns is not allowed, the result is its message.

```idris
playAll [bowlRule 5, applyRules allowed captureOne allowed allowed] start -- => Right (MkGame 1 0 White "")
playAll [bowlRule 5, koRule, bowlRule 0] start -- => Left "this repeats an earlier position"
```
