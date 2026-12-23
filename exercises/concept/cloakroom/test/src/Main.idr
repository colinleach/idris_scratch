module Main

import System
import Tester
import Tester.Runner

import Cloakroom

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

-- The compiler checks that nobody can lose a ticket or use it twice.
failing "There are 0 uses of linear name couple"
  lose : String
  lose = handInBoth 7 8 (\couple => "bye")

failing "Trying to use linear name couple in non-linear context"
  copy : (Couple, Couple)
  copy = handInBoth 7 8 (\couple => (couple, couple))

-- It also checks that these functions still promise to use a ticket once.
useAll : (1 ticket : Ticket) -> String
useAll ticket = collect (moveCoat 1 ticket)

useBoth : (1 couple : Couple) -> Couple
useBoth couple = swapTickets couple

nobody : (0 owner : String) -> String
nobody owner = lostProperty owner "red"

hookOf : Ticket -> Nat
hookOf (MkTicket hook) = hook

hooksOf : (1 couple : Couple) -> (Nat, Nat)
hooksOf (MkCouple (MkTicket left) (MkTicket right)) = (left, right)

tests : List Test
tests =
  [ testEq "1. collect a coat"                 (collect (MkTicket 7)) "the coat from hook 7"
  , testEq "1. collect another coat"           (collect (MkTicket 212)) "the coat from hook 212"
  , testEq "2. move a coat"                    (hookOf (moveCoat 10 (MkTicket 7))) 17
  , testEq "2. move a coat by no places"       (hookOf (moveCoat 0 (MkTicket 7))) 7
  , testEq "3. swap two tickets"               (hooksOf (swapTickets (MkCouple (MkTicket 3) (MkTicket 4)))) (4, 3)
  , testEq "3. swap two tickets twice"         (hooksOf (swapTickets (swapTickets (MkCouple (MkTicket 3) (MkTicket 4))))) (3, 4)
  , testEq "4. hand in two coats"              (hooksOf (handInBoth 7 8 useBoth)) (8, 7)
  , testEq "4. hand in two coats, and get another result" (handInBoth 5 2 hooksOf) (5, 2)
  , testEq "5. a rainy evening"                (hooksOf (rainyEvening 7 8)) (107, 108)
  , testEq "5. another rainy evening"          (hooksOf (rainyEvening 30 0)) (130, 100)
  , testEq "6. a red coat"                     (nobody "Ada") "Found: a red coat"
  , testEq "6. a green coat"                   (lostProperty "Bo" "green") "Found: a green coat"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
