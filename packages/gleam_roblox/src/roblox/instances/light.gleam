import roblox/types.{
  type ClassToken, type Color3, type Instance, type Light, type Unknown,
}

/// Class token for narrowing values to `Light`.
pub fn class() -> ClassToken(Instance(Light(Unknown))) {
  types.class_token("Light")
}

/// Reads the `Brightness` property of `Light`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(self: Instance(Light(sub))) -> Float

/// Sets the `Brightness` property of `Light`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(self: Instance(Light(sub)), value value: Float) -> Nil

/// Reads the `Color` property of `Light`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Light(sub))) -> Color3

/// Sets the `Color` property of `Light`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(Light(sub)), value value: Color3) -> Nil

/// Reads the `Enabled` property of `Light`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Light(sub))) -> Bool

/// Sets the `Enabled` property of `Light`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Light(sub)), value value: Bool) -> Nil

/// Reads the `Shadows` property of `Light`.
@external(javascript, "roblox:get", "Shadows")
pub fn shadows(self: Instance(Light(sub))) -> Bool

/// Sets the `Shadows` property of `Light`.
@external(javascript, "roblox:set", "Shadows")
pub fn set_shadows(self: Instance(Light(sub)), value value: Bool) -> Nil
