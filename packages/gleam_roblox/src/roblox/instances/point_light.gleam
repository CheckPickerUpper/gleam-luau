import roblox/types.{type ClassToken, type Instance, type Light, type PointLight}

/// Class token for narrowing values to `PointLight`.
pub fn class() -> ClassToken(Instance(Light(PointLight))) {
  types.class_token("PointLight")
}

/// Creates a new `PointLight` instance.
@external(javascript, "roblox:new", "PointLight")
pub fn new() -> Instance(Light(PointLight))

/// Reads the `Range` property of `PointLight`.
@external(javascript, "roblox:get", "Range")
pub fn range(self: Instance(Light(PointLight))) -> Float

/// Sets the `Range` property of `PointLight`.
@external(javascript, "roblox:set", "Range")
pub fn set_range(self: Instance(Light(PointLight)), value value: Float) -> Nil
