module Cloakroom

public export
data Ticket : Type where
  MkTicket : (hook : Nat) -> Ticket

public export
data Couple : Type where
  MkCouple : (1 left : Ticket) -> (1 right : Ticket) -> Couple

export
collect : (1 ticket : Ticket) -> String
collect (MkTicket hook) = "the coat from hook \{show hook}"

export
moveCoat : Nat -> (1 ticket : Ticket) -> Ticket
moveCoat places (MkTicket hook) = MkTicket (hook + places)

export
swapTickets : (1 couple : Couple) -> Couple
swapTickets (MkCouple left right) = MkCouple right left

export
handInBoth : Nat -> Nat -> ((1 couple : Couple) -> a) -> a
handInBoth hook1 hook2 visit = visit (MkCouple (MkTicket hook1) (MkTicket hook2))

moveBoth : (1 couple : Couple) -> Couple
moveBoth (MkCouple left right) = MkCouple (moveCoat 100 left) (moveCoat 100 right)

export
rainyEvening : Nat -> Nat -> Couple
rainyEvening hook1 hook2 = handInBoth hook1 hook2 moveBoth

export
lostProperty : (0 owner : String) -> (color : String) -> String
lostProperty _ color = "Found: a \{color} coat"
