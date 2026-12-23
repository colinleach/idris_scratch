module Faceid2

import Data.Vect
import Decidable.Equality

public export
data Shape = Oval | Round | Square

public export
data Eyes = Green | Blue

export
enter : (seen : Shape) -> (known : Shape) -> {auto 0 ok : seen = known} -> String
enter _ _ = "Welcome!"

export
DecEq Eyes where
  decEq eyes1 eyes2 = ?decEqEyes_rhs

export
DecEq Shape where
  decEq shape1 shape2 = ?decEqShape_rhs

export
areSameFace : (Shape, Eyes) -> (Shape, Eyes) -> Bool
areSameFace face1 face2 = ?areSameFace_rhs

export
tryToEnter : Shape -> Shape -> String
tryToEnter seen known = ?tryToEnter_rhs

export
toCode : {n : Nat} -> Vect n Nat -> Maybe (Vect 4 Nat)
toCode digits = ?toCode_rhs
