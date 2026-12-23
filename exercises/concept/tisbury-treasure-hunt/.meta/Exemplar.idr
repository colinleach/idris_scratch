module TisburyTreasureHunt

export
getCoordinate : (String, String) -> String
getCoordinate (_, coordinate) = coordinate

export
convertCoordinate : String -> (String, String)
convertCoordinate coordinate = (substr 0 1 coordinate, substr 1 1 coordinate)

export
compareEntries : (String, String) -> (String, (String, String), String) -> Bool
compareEntries azaraEntry (_, ruiCoordinate, _) =
  convertCoordinate (getCoordinate azaraEntry) == ruiCoordinate

export
combineEntries : (String, String) -> (String, (String, String), String) -> (String, String, String, String)
combineEntries azaraEntry ruiEntry =
  if compareEntries azaraEntry ruiEntry
    then combine azaraEntry ruiEntry
    else ("", "", "", "")
  where
    combine : (String, String) -> (String, (String, String), String) -> (String, String, String, String)
    combine (treasure, coordinate) (location, _, quadrant) =
      (coordinate, location, quadrant, treasure)

export
followClue : (Integer, Integer) -> String
followClue (0, 0) = "Dig here"
followClue (_, 0) = "Follow the beach"
followClue (0, _) = "Follow the river"
followClue _ = "Cross the hills"
