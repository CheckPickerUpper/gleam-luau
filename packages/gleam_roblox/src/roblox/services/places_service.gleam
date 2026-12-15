import roblox/types.{type ClassToken, type Instance, type PlacesService}

/// Class token for narrowing values to `PlacesService`.
pub fn class() -> ClassToken(Instance(PlacesService)) {
  types.class_token("PlacesService")
}

/// Returns the `PlacesService` singleton service.
@external(javascript, "roblox:service", "PlacesService")
pub fn service() -> Instance(PlacesService)
