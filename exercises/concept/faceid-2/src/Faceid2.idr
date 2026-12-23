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
  decEq shape1 shape2 = ?decEqShape_rhs

export
areSameFace : (Shape, Eyes) -> (Shape, Eyes) -> Bool
areSameFace face1 face2 = ?areSameFace_rhs

export
tryToEnter : (Shape, Eyes) -> (Shape, Eyes) -> String
tryToEnter seen known = ?tryToEnter_rhs

export
checkCode : {n : Nat} -> Vect 4 Nat -> Vect n Nat -> String
checkCode secret digits = ?checkCode_rhs
