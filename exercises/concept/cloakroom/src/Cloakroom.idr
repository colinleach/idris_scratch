module Cloakroom

public export
data Ticket : Type where
  MkTicket : (hook : Nat) -> Ticket

public export
data Couple : Type where
  MkCouple : (1 left : Ticket) -> (1 right : Ticket) -> Couple

export
collect : (1 ticket : Ticket) -> String
collect ticket = ?collect_rhs

export
moveCoat : Nat -> (1 ticket : Ticket) -> Ticket
moveCoat places ticket = ?moveCoat_rhs

export
swapTickets : (1 couple : Couple) -> Couple
swapTickets couple = ?swapTickets_rhs

export
handInBoth : Nat -> Nat -> ((1 couple : Couple) -> a) -> a
handInBoth hook1 hook2 visit = ?handInBoth_rhs

export
rainyEvening : Nat -> Nat -> Couple
rainyEvening hook1 hook2 = ?rainyEvening_rhs

export
lostProperty : (0 owner : String) -> (color : String) -> String
lostProperty owner color = ?lostProperty_rhs
