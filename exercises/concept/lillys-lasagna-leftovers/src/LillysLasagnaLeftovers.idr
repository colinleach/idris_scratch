module LillysLasagnaLeftovers

public export
data Style = VeryShort | Shorter | Normal | Longer | VeryLong

export
preparationTime : {default 19 minutesPerLayer : Integer} -> List String -> Integer
preparationTime layers = ?preparationTime_rhs

export
expectedMinutesInOven : {default Normal style : Style} -> Integer
expectedMinutesInOven = ?expectedMinutesInOven_rhs

export
remainingMinutesInOven : {default Normal style : Style} -> Integer -> Integer
remainingMinutesInOven actualMinutes = ?remainingMinutesInOven_rhs

export
splitLeftovers : {default 10 human : Integer} -> {default 10 alien : Integer} -> Integer -> Integer
splitLeftovers weight = ?splitLeftovers_rhs

export
describeLeftovers : {default 10 human : Integer} -> {default 10 alien : Integer} -> Maybe Integer -> String
describeLeftovers weight = ?describeLeftovers_rhs
