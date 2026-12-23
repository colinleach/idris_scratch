module AnnalynsInfiltration

export
canFastAttack : Bool -> Bool
canFastAttack knightIsAwake = ?canFastAttack_rhs

export
canSpy : Bool -> Bool -> Bool -> Bool
canSpy knightIsAwake archerIsAwake prisonerIsAwake = ?canSpy_rhs

export
canSignalPrisoner : Bool -> Bool -> Bool
canSignalPrisoner archerIsAwake prisonerIsAwake = ?canSignalPrisoner_rhs

export
canFreePrisoner : Bool -> Bool -> Bool -> Bool -> Bool
canFreePrisoner knightIsAwake archerIsAwake prisonerIsAwake dogIsPresent = ?canFreePrisoner_rhs
