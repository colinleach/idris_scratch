module CurrencyExchange

export
exchangeMoney : Double -> Double -> Double
exchangeMoney budget exchangeRate = budget / exchangeRate

export
getChange : Double -> Double -> Double
getChange budget exchangingValue = budget - exchangingValue

export
valueOfBills : Integer -> Integer -> Integer
valueOfBills denomination numberOfBills = denomination * numberOfBills

export
numberOfBills : Double -> Integer -> Integer
numberOfBills amount denomination = div (cast amount) denomination

export
leftoverOfBills : Integer -> Integer -> Integer
leftoverOfBills amount denomination = mod amount denomination

rateWithFee : Double -> Integer -> Double
rateWithFee exchangeRate spread = exchangeRate * (1 + cast spread / 100)

export
exchangeableValue : Double -> Double -> Integer -> Integer -> Integer
exchangeableValue budget exchangeRate spread denomination =
  valueOfBills denomination
    (numberOfBills (exchangeMoney budget (rateWithFee exchangeRate spread)) denomination)
