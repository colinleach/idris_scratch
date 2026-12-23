module TisburyTreasureHunt

export
getCoordinate : (String, String) -> String
getCoordinate azaraEntry = ?getCoordinate_rhs

export
convertCoordinate : String -> (String, String)
convertCoordinate coordinate = ?convertCoordinate_rhs

export
compareEntries : (String, String) -> (String, (String, String), String) -> Bool
compareEntries azaraEntry ruiEntry = ?compareEntries_rhs

export
combineEntries : (String, String) -> (String, (String, String), String) -> (String, String, String, String)
combineEntries azaraEntry ruiEntry = ?combineEntries_rhs

export
followClue : (Integer, Integer) -> String
followClue steps = ?followClue_rhs
