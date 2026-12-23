module AirportRobot

public export
interface Greeter a where
  languageName : a -> String
  greet : a -> String -> String
  sayGoodbye : a -> String -> String
  sayGoodbye _ visitor = "Goodbye \{visitor}!"

public export
data Italian = MkItalian

public export
data Portuguese = MkPortuguese

public export
data German = MkGerman

public export
record Passport where
  constructor MkPassport
  holder : String
  number : Integer

export
sayHello : Greeter a => a -> String -> String
sayHello language visitor =
  "I can speak \{languageName language}: \{greet language visitor}"

export
Greeter Italian where
  languageName _ = "Italian"
  greet _ visitor = "Ciao \{visitor}!"

export
Greeter Portuguese where
  languageName _ = "Portuguese"
  greet _ visitor = "Olá \{visitor}!"

export
Greeter German where
  languageName _ = "German"
  greet _ visitor = "Hallo \{visitor}!"
  sayGoodbye _ visitor = "Tschüss \{visitor}!"

export
Show Passport where
  show passport = "\{passport.holder} (passport \{show passport.number})"

export
Eq Passport where
  passport1 == passport2 = passport1.number == passport2.number
