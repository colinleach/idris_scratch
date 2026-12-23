module LillysLasagnaLeftovers

public export
data Style = VeryShort | Shorter | Normal | Longer | VeryLong

export
preparationTime : {default 19 minutesPerLayer : Integer} -> List String -> Integer
preparationTime layers = minutesPerLayer * cast (length layers)

export
expectedMinutesInOven : {default Normal style : Style} -> Integer
expectedMinutesInOven =
  case style of
    VeryShort => 137
    Shorter => 237
    Normal => 337
    Longer => 437
    VeryLong => 537

export
remainingMinutesInOven : {default Normal style : Style} -> Integer -> Integer
remainingMinutesInOven actualMinutes =
  expectedMinutesInOven {style = style} - actualMinutes

export
splitLeftovers : {default 10 human : Integer} -> {default 10 alien : Integer} -> Integer -> Integer
splitLeftovers weight = weight - human - alien

export
describeLeftovers : {default 10 human : Integer} -> {default 10 alien : Integer} -> Maybe Integer -> String
describeLeftovers Nothing = "Just split it"
describeLeftovers (Just 0) = "Someone was hungry"
describeLeftovers (Just weight) =
  "\{show (splitLeftovers {human = human, alien = alien} weight)} left over"
