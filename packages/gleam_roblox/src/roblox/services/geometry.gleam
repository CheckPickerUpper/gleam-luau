import roblox/types.{type ClassToken, type Geometry, type Instance}

/// Class token for narrowing values to `Geometry`.
pub fn class() -> ClassToken(Instance(Geometry)) {
  types.class_token("Geometry")
}

/// Returns the `Geometry` singleton service.
@external(javascript, "roblox:service", "Geometry")
pub fn service() -> Instance(Geometry)
