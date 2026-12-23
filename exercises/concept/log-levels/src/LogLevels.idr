module LogLevels

import Data.String

export
logLevel : String -> String
logLevel line = ?logLevel_rhs

export
message : String -> String
message line = ?message_rhs

export
reformat : String -> String
reformat line = ?reformat_rhs

export
shortFormat : String -> String
shortFormat line = ?shortFormat_rhs

export
longFormat : String -> String
longFormat shortLine = ?longFormat_rhs
