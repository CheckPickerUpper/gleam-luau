import roblox/types.{type ClassToken, type Color3, type Instance, type Smoke}

/// Class token for narrowing values to `Smoke`.
pub fn class() -> ClassToken(Instance(Smoke)) {
  types.class_token("Smoke")
}

/// Creates a new `Smoke` instance.
@external(javascript, "roblox:new", "Smoke")
pub fn new() -> Instance(Smoke)

/// Reads the `Color` property of `Smoke`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(Smoke)) -> Color3

/// Sets the `Color` property of `Smoke`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(Smoke), value value: Color3) -> Nil

/// Reads the `Enabled` property of `Smoke`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Smoke)) -> Bool

/// Sets the `Enabled` property of `Smoke`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Smoke), value value: Bool) -> Nil

/// Reads the `Opacity` property of `Smoke`.
@external(javascript, "roblox:get", "Opacity")
pub fn opacity(self: Instance(Smoke)) -> Float

/// Sets the `Opacity` property of `Smoke`.
@external(javascript, "roblox:set", "Opacity")
pub fn set_opacity(self: Instance(Smoke), value value: Float) -> Nil

/// Reads the `RiseVelocity` property of `Smoke`.
@external(javascript, "roblox:get", "RiseVelocity")
pub fn rise_velocity(self: Instance(Smoke)) -> Float

/// Sets the `RiseVelocity` property of `Smoke`.
@external(javascript, "roblox:set", "RiseVelocity")
pub fn set_rise_velocity(self: Instance(Smoke), value value: Float) -> Nil

/// Reads the `Size` property of `Smoke`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(Smoke)) -> Float

/// Sets the `Size` property of `Smoke`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(self: Instance(Smoke), value value: Float) -> Nil

/// Reads the `TimeScale` property of `Smoke`.
@external(javascript, "roblox:get", "TimeScale")
pub fn time_scale(self: Instance(Smoke)) -> Float

/// Sets the `TimeScale` property of `Smoke`.
@external(javascript, "roblox:set", "TimeScale")
pub fn set_time_scale(self: Instance(Smoke), value value: Float) -> Nil
