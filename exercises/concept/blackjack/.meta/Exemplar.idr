module Blackjack

export
cardValue : String -> Integer
cardValue "ace" = 11
cardValue "two" = 2
cardValue "three" = 3
cardValue "four" = 4
cardValue "five" = 5
cardValue "six" = 6
cardValue "seven" = 7
cardValue "eight" = 8
cardValue "nine" = 9
cardValue "ten" = 10
cardValue "jack" = 10
cardValue "queen" = 10
cardValue "king" = 10
cardValue _ = 0

export
handName : Integer -> String
handName 22 = "pair of aces"
handName 21 = "blackjack"
handName value =
  if value >= 17 then "strong"
  else if value >= 12 then "medium"
  else "weak"

export
firstTurn : String -> String -> String -> String
firstTurn card1 card2 dealerCard =
  case handName (cardValue card1 + cardValue card2) of
    "pair of aces" => "P"
    "blackjack" => if dealer < 10 then "W" else "S"
    "strong" => "S"
    "medium" => if dealer < 7 then "S" else "H"
    _ => "H"
  where
    dealer : Integer
    dealer = cardValue dealerCard
