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
answer rating = ?answer_rhs

export
rateActivity : Activity -> Rating
rateActivity activity = ?rateActivity_rhs

export
describeActivity : Activity -> String
describeActivity activity = ?describeActivity_rhs

export
suggestInstead : Activity -> Activity
suggestInstead activity = ?suggestInstead_rhs
