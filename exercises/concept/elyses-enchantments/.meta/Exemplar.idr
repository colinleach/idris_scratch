module ElysesEnchantments

import Data.Vect

export
topCard : Vect (S n) Integer -> Integer
topCard deck = head deck

export
addToTop : Integer -> Vect n Integer -> Vect (S n) Integer
addToTop card deck = card :: deck

export
removeTop : Vect (S n) Integer -> Vect n Integer
removeTop deck = tail deck

export
swapTopTwo : Vect (S (S n)) Integer -> Vect (S (S n)) Integer
swapTopTwo (first :: second :: rest) = second :: first :: rest

export
addToBottom : Integer -> Vect n Integer -> Vect (S n) Integer
addToBottom card [] = [card]
addToBottom card (first :: rest) = first :: addToBottom card rest

export
removeBottom : Vect (S n) Integer -> Vect n Integer
removeBottom [_] = []
removeBottom (first :: second :: rest) = first :: removeBottom (second :: rest)

export
sameCards : Vect n Integer -> Vect n Integer -> Vect n Bool
sameCards deck1 deck2 = zipWith (==) deck1 deck2
