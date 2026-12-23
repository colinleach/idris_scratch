module ExpeditionRations

rationsPerCrate : Integer
rationsPerCrate = 8

-- Divides, and rounds up.
divideUp : Integer -> Integer -> Integer
divideUp amount size = div (amount + size - 1) size

export
cratesToBuy : Integer -> Integer -> Integer
cratesToBuy travelers rationsEach =
  divideUp (travelers * rationsEach) rationsPerCrate

export
spareRations : Integer -> Integer -> Integer
spareRations travelers rationsEach =
  let
    bought = cratesToBuy travelers rationsEach * rationsPerCrate
    needed = travelers * rationsEach
  in bought - needed

export
supplyCost : Integer -> Integer -> Integer
supplyCost travelers rationsEach = crates * pricePerCrate
  where
    crates : Integer
    crates = cratesToBuy travelers rationsEach

    pricePerCrate : Integer
    pricePerCrate = if crates >= 5 then 10 else 12

export
costPerTraveler : Integer -> Integer -> Integer
costPerTraveler travelers rationsEach =
  let cost = supplyCost travelers rationsEach
  in divideUp cost travelers
