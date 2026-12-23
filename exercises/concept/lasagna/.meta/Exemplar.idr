module Lasagna

export
expectedMinutesInOven : Integer
expectedMinutesInOven = 40

export
remainingMinutesInOven : Integer -> Integer
remainingMinutesInOven actualMinutes = expectedMinutesInOven - actualMinutes

export
preparationTime : Integer -> Integer
preparationTime layers = 2 * layers

export
totalTime : Integer -> Integer -> Integer
totalTime layers actualMinutes = preparationTime layers + actualMinutes
