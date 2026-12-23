module ValentinesDay

public export
data Rating = Good | Unsure | Bad

public export
data Cuisine = Korean | Turkish

public export
data Genre = Crime | Horror | Romance | Thriller

public export
data Activity
  = BoardGame
  | Chill
  | Movie Genre
  | Restaurant Cuisine
  | Walk Integer

export
answer : Rating -> String
answer Good = "Yes, please!"
answer Unsure = "Let me think about it."
answer Bad = "No, thank you."

export
rateActivity : Activity -> Rating
rateActivity BoardGame = Bad
rateActivity Chill = Bad
rateActivity (Movie Romance) = Good
rateActivity (Movie _) = Bad
rateActivity (Restaurant Korean) = Good
rateActivity (Restaurant Turkish) = Unsure
rateActivity (Walk distance) =
  if distance < 3 then Good
  else if distance < 5 then Unsure
  else Bad

genreName : Genre -> String
genreName Crime = "crime"
genreName Horror = "horror"
genreName Romance = "romance"
genreName Thriller = "thriller"

cuisineName : Cuisine -> String
cuisineName Korean = "Korean"
cuisineName Turkish = "Turkish"

export
describeActivity : Activity -> String
describeActivity BoardGame = "Play a board game"
describeActivity Chill = "Chill out"
describeActivity (Movie genre) = "Watch a \{genreName genre} movie"
describeActivity (Restaurant cuisine) = "Eat \{cuisineName cuisine} food"
describeActivity (Walk distance) = "Walk \{show distance} km"

export
suggestInstead : Activity -> Activity
suggestInstead BoardGame = Walk 2
suggestInstead Chill = Walk 2
suggestInstead (Movie _) = Movie Romance
suggestInstead (Restaurant _) = Restaurant Korean
suggestInstead (Walk distance) = Walk (div distance 2)
