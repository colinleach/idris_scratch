module AnnalynsInfiltration

export
canFastAttack : Bool -> Bool
canFastAttack knightIsAwake = not knightIsAwake

export
canSpy : Bool -> Bool -> Bool -> Bool
canSpy knightIsAwake archerIsAwake prisonerIsAwake =
  knightIsAwake || archerIsAwake || prisonerIsAwake

export
canSignalPrisoner : Bool -> Bool -> Bool
canSignalPrisoner archerIsAwake prisonerIsAwake =
  prisonerIsAwake && not archerIsAwake

export
canFreePrisoner : Bool -> Bool -> Bool -> Bool -> Bool
canFreePrisoner knightIsAwake archerIsAwake prisonerIsAwake dogIsPresent =
  (dogIsPresent && not archerIsAwake)
    || (prisonerIsAwake && not knightIsAwake && not archerIsAwake)
