module Secrets

import Data.Bits

export
shiftBack : Bits8 -> Fin 8 -> Bits8
shiftBack value places = shiftR value places

export
setBits : Bits8 -> Bits8 -> Bits8
setBits value mask = value .|. mask

export
flipBits : Bits8 -> Bits8 -> Bits8
flipBits value mask = xor value mask

export
clearBits : Bits8 -> Bits8 -> Bits8
clearBits value mask = value .&. complement mask

export
isBitSet : Bits8 -> Fin 8 -> Bool
isBitSet value position = shiftR value position .&. 1 == 1

export
decrypt : Bits8 -> Bits8 -> Bits8
decrypt value key =
  if isBitSet value 0
    then shiftBack (flipBits value key) 1
    else shiftBack value 1
