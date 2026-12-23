module ElysesTransformativeEnchantments

import Data.Vect

export
seeingDouble : Vect n Integer -> Vect n Integer
seeingDouble deck = map (* 2) deck

export
twoIsSpecial : Vect n Integer -> (m ** Vect m Integer)
twoIsSpecial deck = filter (== 2) deck

export
threeOfEachThree : Vect n Integer -> (m ** Vect m Integer)
threeOfEachThree [] = (_ ** [])
threeOfEachThree (card :: rest) =
  let (_ ** cards) = threeOfEachThree rest
  in if card == 3 then (_ ** 3 :: 3 :: 3 :: cards) else (_ ** card :: cards)

export
makeDeck : List Integer -> (n ** Vect n Integer)
makeDeck [] = (_ ** [])
makeDeck (card :: rest) =
  let (_ ** cards) = makeDeck rest
  in (_ ** card :: cards)

export
describe : (n ** Vect n Integer) -> String
describe (n ** cards) = "\{show n} cards, worth \{show (sum cards)} points"

export
joinDecks : (n ** Vect n Integer) -> (m ** Vect m Integer) -> (k ** Vect k Integer)
joinDecks (_ ** cards1) (_ ** cards2) = (_ ** cards1 ++ cards2)
