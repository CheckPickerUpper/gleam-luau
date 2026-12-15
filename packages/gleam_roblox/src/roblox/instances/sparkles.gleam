import roblox/types.{type ClassToken, type Color3, type Instance, type Sparkles}

/// Class token for narrowing values to `Sparkles`.
pub fn class() -> ClassToken(Instance(Sparkles)) {
  types.class_token("Sparkles")
}

/// Creates a new `Sparkles` instance.
@external(javascript, "roblox:new", "Sparkles")
pub fn new() -> Instance(Sparkles)

/// Reads the `Enabled` property of `Sparkles`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Sparkles)) -> Bool

/// Sets the `Enabled` property of `Sparkles`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Sparkles), value value: Bool) -> Nil

/// Reads the `SparkleColor` property of `Sparkles`.
@external(javascript, "roblox:get", "SparkleColor")
pub fn sparkle_color(self: Instance(Sparkles)) -> Color3

/// Sets the `SparkleColor` property of `Sparkles`.
@external(javascript, "roblox:set", "SparkleColor")
pub fn set_sparkle_color(self: Instance(Sparkles), value value: Color3) -> Nil

/// Reads the `TimeScale` property of `Sparkles`.
@external(javascript, "roblox:get", "TimeScale")
pub fn time_scale(self: Instance(Sparkles)) -> Float

/// Sets the `TimeScale` property of `Sparkles`.
@external(javascript, "roblox:set", "TimeScale")
pub fn set_time_scale(self: Instance(Sparkles), value value: Float) -> Nil
