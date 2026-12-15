import roblox/types.{
  type Atmosphere, type ClassToken, type Color3, type Instance,
}

/// Class token for narrowing values to `Atmosphere`.
pub fn class() -> ClassToken(Instance(Atmosphere)) {
  types.class_token("Atmosphere")
}

/// Creates a new `Atmosphere` instance.
@external(javascript, "roblox:new", "Atmosphere")
pub fn new() -> Instance(Atmosphere)

/// Reads the `Color` property of `Atmosphere`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Atmosphere)) -> Color3

/// Sets the `Color` property of `Atmosphere`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(Atmosphere), value value: Color3) -> Nil

/// Reads the `Decay` property of `Atmosphere`.
@external(javascript, "roblox:get", "Decay")
pub fn decay(self: Instance(Atmosphere)) -> Color3

/// Sets the `Decay` property of `Atmosphere`.
@external(javascript, "roblox:set", "Decay")
pub fn set_decay(self: Instance(Atmosphere), value value: Color3) -> Nil

/// Reads the `Density` property of `Atmosphere`.
@external(javascript, "roblox:get", "Density")
pub fn density(self: Instance(Atmosphere)) -> Float

/// Sets the `Density` property of `Atmosphere`.
@external(javascript, "roblox:set", "Density")
pub fn set_density(self: Instance(Atmosphere), value value: Float) -> Nil

/// Reads the `Glare` property of `Atmosphere`.
@external(javascript, "roblox:get", "Glare")
pub fn glare(self: Instance(Atmosphere)) -> Float

/// Sets the `Glare` property of `Atmosphere`.
@external(javascript, "roblox:set", "Glare")
pub fn set_glare(self: Instance(Atmosphere), value value: Float) -> Nil

/// Reads the `Haze` property of `Atmosphere`.
@external(javascript, "roblox:get", "Haze")
pub fn haze(self: Instance(Atmosphere)) -> Float

/// Sets the `Haze` property of `Atmosphere`.
@external(javascript, "roblox:set", "Haze")
pub fn set_haze(self: Instance(Atmosphere), value value: Float) -> Nil

/// Reads the `Offset` property of `Atmosphere`.
@external(javascript, "roblox:get", "Offset")
pub fn offset(self: Instance(Atmosphere)) -> Float

/// Sets the `Offset` property of `Atmosphere`.
@external(javascript, "roblox:set", "Offset")
pub fn set_offset(self: Instance(Atmosphere), value value: Float) -> Nil

/// Reads the `StartDistance` property of `Atmosphere`.
@external(javascript, "roblox:get", "StartDistance")
pub fn start_distance(self: Instance(Atmosphere)) -> Float

/// Sets the `StartDistance` property of `Atmosphere`.
@external(javascript, "roblox:set", "StartDistance")
pub fn set_start_distance(self: Instance(Atmosphere), value value: Float) -> Nil
