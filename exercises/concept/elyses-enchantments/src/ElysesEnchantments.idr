module ElysesEnchantments

import Data.Vect

export
topCard : Vect (S n) Integer -> Integer
topCard deck = ?topCard_rhs

export
addToTop : Integer -> Vect n Integer -> Vect (S n) Integer
addToTop card deck = ?addToTop_rhs

export
removeTop : Vect (S n) Integer -> Vect n Integer
removeTop deck = ?removeTop_rhs

export
swapTopTwo : Vect (S (S n)) Integer -> Vect (S (S n)) Integer
swapTopTwo deck = ?swapTopTwo_rhs

export
addToBottom : Integer -> Vect n Integer -> Vect (S n) Integer
addToBottom card deck = ?addToBottom_rhs

export
removeBottom : Vect (S n) Integer -> Vect n Integer
removeBottom deck = ?removeBottom_rhs

export
sameCards : Vect n Integer -> Vect n Integer -> Vect n Bool
sameCards deck1 deck2 = ?sameCards_rhs
