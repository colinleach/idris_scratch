module Faceid2

import Data.Vect
import Decidable.Equality

public export
data Shape = Oval | Round | Square

public export
data Eyes = Green | Blue

export
DecEq Eyes where
  decEq Green Green = Yes Refl
  decEq Blue Blue = Yes Refl
  decEq Green Blue = No (\case Refl impossible)
  decEq Blue Green = No (\case Refl impossible)

export
enter :
  (seen : (Shape, Eyes)) ->
  (known : (Shape, Eyes)) ->
  {auto 0 sameShape : fst seen = fst known} ->
  {auto 0 sameEyes : snd seen = snd known} ->
  String
enter _ _ = "Welcome!"

export
DecEq Shape where
  decEq Oval Oval = Yes Refl
  decEq Round Round = Yes Refl
  decEq Square Square = Yes Refl
  decEq Oval Round = No (\case Refl impossible)
  decEq Oval Square = No (\case Refl impossible)
  decEq Round Oval = No (\case Refl impossible)
  decEq Round Square = No (\case Refl impossible)
  decEq Square Oval = No (\case Refl impossible)
  decEq Square Round = No (\case Refl impossible)

export
areSameFace : (Shape, Eyes) -> (Shape, Eyes) -> Bool
areSameFace (shape1, eyes1) (shape2, eyes2) =
  case (decEq shape1 shape2, decEq eyes1 eyes2) of
    (Yes _, Yes _) => True
    _ => False

export
tryToEnter : (Shape, Eyes) -> (Shape, Eyes) -> String
tryToEnter (shape1, eyes1) (shape2, eyes2) =
  case decEq shape1 shape2 of
    No _ => "The shape is wrong."
    Yes sameShape =>
      case decEq eyes1 eyes2 of
        No _ => "The eyes are wrong."
        Yes sameEyes => enter (shape1, eyes1) (shape2, eyes2)

export
checkCode : {n : Nat} -> Vect 4 Nat -> Vect n Nat -> String
checkCode secret digits =
  case decEq n 4 of
    No _ => "A code has 4 digits."
    Yes Refl => if digits == secret then "Welcome!" else "The code is wrong."
