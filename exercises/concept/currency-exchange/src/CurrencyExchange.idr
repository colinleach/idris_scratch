module CurrencyExchange

export
exchangeMoney : Double -> Double -> Double
exchangeMoney budget exchangeRate = ?exchangeMoney_rhs

export
getChange : Double -> Double -> Double
getChange budget exchangingValue = ?getChange_rhs

export
valueOfBills : Integer -> Integer -> Integer
valueOfBills denomination numberOfBills = ?valueOfBills_rhs

export
numberOfBills : Double -> Integer -> Integer
numberOfBills amount denomination = ?numberOfBills_rhs

export
leftoverOfBills : Integer -> Integer -> Integer
leftoverOfBills amount denomination = ?leftoverOfBills_rhs

export
exchangeableValue : Double -> Double -> Integer -> Integer -> Integer
exchangeableValue budget exchangeRate spread denomination = ?exchangeableValue_rhs
