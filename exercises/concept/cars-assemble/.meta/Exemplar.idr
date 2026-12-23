module CarsAssemble

carsPerHour : Integer
carsPerHour = 221

export
successRate : Integer -> Double
successRate speed =
  if speed == 0 then 0
  else if speed <= 4 then 1
  else if speed <= 8 then 0.9
  else if speed == 9 then 0.8
  else 0.77

export
productionRatePerHour : Integer -> Double
productionRatePerHour speed = cast (speed * carsPerHour) * successRate speed

export
workingItemsPerMinute : Integer -> Integer
workingItemsPerMinute speed = cast (productionRatePerHour speed / 60)
