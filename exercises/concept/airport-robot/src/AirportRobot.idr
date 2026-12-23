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
sayHello language visitor = ?sayHello_rhs

export
Greeter Italian where
  languageName _ = ?italianLanguageName_rhs
  greet _ visitor = ?italianGreet_rhs

export
Greeter Portuguese where
  languageName _ = ?portugueseLanguageName_rhs
  greet _ visitor = ?portugueseGreet_rhs

export
Greeter German where
  languageName _ = ?germanLanguageName_rhs
  greet _ visitor = ?germanGreet_rhs

export
Show Passport where
  show passport = ?showPassport_rhs

export
Eq Passport where
  passport1 == passport2 = ?eqPassport_rhs
