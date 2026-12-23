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
bowlRule stones game = do
  when (stones == 0) (Left "no stones left")
  pure game

export
bothRules : (Game -> Either String Game) -> (Game -> Either String Game) -> Game -> Either String Game
bothRules rule1 rule2 game = rule1 game >>= rule2

changePlayer : Game -> Game
changePlayer game =
  case game.player of
    Black => { player := White } game
    White => { player := Black } game

export
applyRules :
  (pointRule : Game -> Either String Game) ->
  (capture : Game -> Game) ->
  (libertyRule : Game -> Either String Game) ->
  (koRule : Game -> Either String Game) ->
  Game -> Either String Game
applyRules pointRule capture libertyRule koRule game = do
  placed <- pointRule game
  let captured = capture placed
  free <- libertyRule captured
  final <- koRule free
  pure (changePlayer final)

export
playTurn : (Game -> Either String Game) -> Game -> Game
playTurn turn game =
  case turn game of
    Left message => { error := message } game
    Right next => next

export
playAll : List (Game -> Either String Game) -> Game -> Either String Game
playAll [] game = Right game
playAll (turn :: rest) game = turn game >>= playAll rest
