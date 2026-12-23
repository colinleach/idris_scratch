# Instructions

You run the cloakroom of a theater.
Guests hand in their coats, and get a ticket with the number of the hook.
At the end of the evening, everybody hands in a ticket, and gets a coat.

Last year was a disaster: some tickets were lost, and others were used twice.
This year, tickets are *linear*, so the compiler makes sure that each of them is used exactly once.

These types are already defined for you, at the top of the file:

```idris
public export
data Ticket : Type where
  MkTicket : (hook : Nat) -> Ticket

public export
data Couple : Type where
  MkCouple : (1 left : Ticket) -> (1 right : Ticket) -> Couple
```

`public export` lets the tests use the constructors, as well as the types.
Leave these definitions as they are.

- A `Ticket` has the number of a hook.
- A `Couple` is two people with a ticket each.
  The `1` before each part says that both tickets have to be used exactly once, too.

The types of your functions are already written as well.
The quantities in them are the point of this exercise, so leave them where they are.

## 1. Collect a coat

Define the function `collect`, of type `(1 ticket : Ticket) -> String`.
It takes a ticket, and returns which coat the guest gets:

```idris
collect (MkTicket 7) -- => "the coat from hook 7"
```

## 2. Move a coat

Sometimes a coat has to be moved along the rail, and then the ticket needs another number.

Define the function `moveCoat`, of type `Nat -> (1 ticket : Ticket) -> Ticket`.
It takes a number of places and a ticket, and returns the ticket for the hook that is this many places further on.

```idris
moveCoat 10 (MkTicket 7) -- => MkTicket 17
```

## 3. Swap two tickets

A couple has mixed up their tickets.

Define the function `swapTickets`, of type `(1 couple : Couple) -> Couple`.
It takes a couple, and returns it with the two tickets swapped.

```idris
swapTickets (MkCouple (MkTicket 3) (MkTicket 4)) -- => MkCouple (MkTicket 4) (MkTicket 3)
```

## 4. Hand in two coats

Whoever gets a ticket has to promise to use it exactly once.
So you do not simply give out the tickets.
Instead, the guests tell you what to do with them, with a function that makes this promise.

Define the function `handInBoth`, of type `Nat -> Nat -> ((1 couple : Couple) -> a) -> a`.
It takes the numbers of two hooks, and the function of the couple.
It makes a ticket for each hook, the first one for the left person, and returns the result of the function for this couple.

```idris
handInBoth 3 4 swapTickets -- => MkCouple (MkTicket 4) (MkTicket 3)
```

Guests who would lose their tickets get nowhere:

```idris
careless : String
careless = handInBoth 3 4 (\couple => "bye") -- Error: There are 0 uses of linear name couple.
```

## 5. Get through a rainy evening

On a rainy evening, all the coats are moved to a dry rail, 100 places further on.

Define the function `rainyEvening`, of type `Nat -> Nat -> Couple`.
It takes the numbers of the two hooks on which the coats of a couple hang at first.
The two coats are handed in, and then both are moved to the dry rail.
The result is the couple with the new tickets.
Use `handInBoth`.

```idris
rainyEvening 7 8 -- => MkCouple (MkTicket 107) (MkTicket 108)
```

## 6. Put up a notice

Sometimes a coat is left behind, and you put up a notice.
You know the owner's name, but it is private, and must not be on the notice.

Define the function `lostProperty`, of type `(0 owner : String) -> (color : String) -> String`.
It takes the name of the owner and the color of the coat, and returns the text of the notice.
The `0` makes sure that the name cannot become a part of it.

```idris
lostProperty "Ada" "red" -- => "Found: a red coat"
```
