module Go

public export
data Player = Black | White

public export
record Game where
  constructor MkGame
  capturedByBlack : Nat
  capturedByWhite : Nat
  player : Player
  error : String

export
bowlRule : Nat -> Game -> Either String Game
bowlRule stones game = ?bowlRule_rhs

export
bothRules : (Game -> Either String Game) -> (Game -> Either String Game) -> Game -> Either String Game
bothRules rule1 rule2 game = ?bothRules_rhs

export
applyRules :
  (pointRule : Game -> Either String Game) ->
  (capture : Game -> Game) ->
  (libertyRule : Game -> Either String Game) ->
  (koRule : Game -> Either String Game) ->
  Game -> Either String Game
applyRules pointRule capture libertyRule koRule game = ?applyRules_rhs

export
playTurn : (Game -> Either String Game) -> Game -> Game
playTurn turn game = ?playTurn_rhs

export
playAll : List (Game -> Either String Game) -> Game -> Either String Game
playAll turns game = ?playAll_rhs
