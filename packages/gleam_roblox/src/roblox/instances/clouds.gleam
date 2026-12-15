import roblox/types.{type ClassToken, type Clouds, type Color3, type Instance}

/// Class token for narrowing values to `Clouds`.
pub fn class() -> ClassToken(Instance(Clouds)) {
  types.class_token("Clouds")
}

/// Creates a new `Clouds` instance.
@external(javascript, "roblox:new", "Clouds")
pub fn new() -> Instance(Clouds)

/// Reads the `Color` property of `Clouds`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Clouds)) -> Color3

/// Sets the `Color` property of `Clouds`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(Clouds), value value: Color3) -> Nil

/// Reads the `Cover` property of `Clouds`.
@external(javascript, "roblox:get", "Cover")
pub fn cover(self: Instance(Clouds)) -> Float

/// Sets the `Cover` property of `Clouds`.
@external(javascript, "roblox:set", "Cover")
pub fn set_cover(self: Instance(Clouds), value value: Float) -> Nil

/// Reads the `Density` property of `Clouds`.
@external(javascript, "roblox:get", "Density")
pub fn density(self: Instance(Clouds)) -> Float

/// Sets the `Density` property of `Clouds`.
@external(javascript, "roblox:set", "Density")
pub fn set_density(self: Instance(Clouds), value value: Float) -> Nil

/// Reads the `Enabled` property of `Clouds`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Clouds)) -> Bool

/// Sets the `Enabled` property of `Clouds`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Clouds), value value: Bool) -> Nil
