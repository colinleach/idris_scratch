module ArbitersDoor

import Data.Vect

%default total

public export
numeral : Nat -> Nat -> Nat -> Nat
numeral coils heels strokes = 100 * coils + 10 * heels + strokes

public export
data Tile = Sun | Moon

public export
turn : Tile -> Tile
turn Sun = Moon
turn Moon = Sun

public export
marks : Nat -> a -> List a
marks 0 _ = []
marks (S count) mark = mark :: marks count mark

export
firstNumeral : numeral 1 4 4 = 144
firstNumeral = ?firstNumeral_rhs

export
turnTwice : (tile : Tile) -> turn (turn tile) = tile
turnTwice tile = ?turnTwice_rhs

export
sameWeight : (weight : a -> Nat) -> x = y -> weight x = weight y
sameWeight weight same = ?sameWeight_rhs

export
followTrail : x = y -> z = y -> x = z
followTrail rubbing plate = ?followTrail_rhs

export
countMarks : (count : Nat) -> (mark : a) -> length (marks count mark) = count
countMarks count mark = ?countMarks_rhs

export
relabel : m = n -> Vect m a -> Vect n a
relabel same shelf = ?relabel_rhs
