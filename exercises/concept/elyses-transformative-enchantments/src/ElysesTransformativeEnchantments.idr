module ElysesTransformativeEnchantments

import Data.Vect

export
seeingDouble : Vect n Integer -> Vect n Integer
seeingDouble deck = ?seeingDouble_rhs

export
twoIsSpecial : Vect n Integer -> (m ** Vect m Integer)
twoIsSpecial deck = ?twoIsSpecial_rhs

export
threeOfEachThree : Vect n Integer -> (m ** Vect m Integer)
threeOfEachThree deck = ?threeOfEachThree_rhs

export
makeDeck : List Integer -> (n ** Vect n Integer)
makeDeck cards = ?makeDeck_rhs

export
describe : (n ** Vect n Integer) -> String
describe deck = ?describe_rhs

export
joinDecks : (n ** Vect n Integer) -> (m ** Vect m Integer) -> (k ** Vect k Integer)
joinDecks deck1 deck2 = ?joinDecks_rhs
