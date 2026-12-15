import roblox/types.{type ClassToken, type Color3, type Fire, type Instance}

/// Class token for narrowing values to `Fire`.
pub fn class() -> ClassToken(Instance(Fire)) {
  types.class_token("Fire")
}

/// Creates a new `Fire` instance.
@external(javascript, "roblox:new", "Fire")
pub fn new() -> Instance(Fire)

/// Reads the `Color` property of `Fire`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Fire)) -> Color3

/// Sets the `Color` property of `Fire`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(Fire), value value: Color3) -> Nil

/// Reads the `Enabled` property of `Fire`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Fire)) -> Bool

/// Sets the `Enabled` property of `Fire`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Fire), value value: Bool) -> Nil

/// Reads the `Heat` property of `Fire`.
@external(javascript, "roblox:get", "Heat")
pub fn heat(self: Instance(Fire)) -> Float

/// Sets the `Heat` property of `Fire`.
@external(javascript, "roblox:set", "Heat")
pub fn set_heat(self: Instance(Fire), value value: Float) -> Nil

/// Reads the `SecondaryColor` property of `Fire`.
@external(javascript, "roblox:get", "SecondaryColor")
pub fn secondary_color(self: Instance(Fire)) -> Color3

/// Sets the `SecondaryColor` property of `Fire`.
@external(javascript, "roblox:set", "SecondaryColor")
pub fn set_secondary_color(self: Instance(Fire), value value: Color3) -> Nil

/// Reads the `Size` property of `Fire`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(Fire)) -> Float

/// Sets the `Size` property of `Fire`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(self: Instance(Fire), value value: Float) -> Nil

/// Reads the `TimeScale` property of `Fire`.
@external(javascript, "roblox:get", "TimeScale")
pub fn time_scale(self: Instance(Fire)) -> Float

/// Sets the `TimeScale` property of `Fire`.
@external(javascript, "roblox:set", "TimeScale")
pub fn set_time_scale(self: Instance(Fire), value value: Float) -> Nil
