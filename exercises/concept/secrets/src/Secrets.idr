module Secrets

import Data.Bits

export
shiftBack : Bits8 -> Fin 8 -> Bits8
shiftBack value places = ?shiftBack_rhs

export
setBits : Bits8 -> Bits8 -> Bits8
setBits value mask = ?setBits_rhs

export
flipBits : Bits8 -> Bits8 -> Bits8
flipBits value mask = ?flipBits_rhs

export
clearBits : Bits8 -> Bits8 -> Bits8
clearBits value mask = ?clearBits_rhs

export
isBitSet : Bits8 -> Fin 8 -> Bool
isBitSet value position = ?isBitSet_rhs

export
decrypt : Bits8 -> Bits8 -> Bits8
decrypt value key = ?decrypt_rhs
