module Lasagna

export
expectedMinutesInOven : Integer
expectedMinutesInOven = ?expectedMinutesInOven_rhs

export
remainingMinutesInOven : Integer -> Integer
remainingMinutesInOven actualMinutes = ?remainingMinutesInOven_rhs

export
preparationTime : Integer -> Integer
preparationTime layers = ?preparationTime_rhs

export
totalTime : Integer -> Integer -> Integer
totalTime layers actualMinutes = ?totalTime_rhs
