import roblox/enums/ui_blur_strength
import roblox/types.{type ClassToken, type Color3, type Instance, type UIBlur}

/// Class token for narrowing values to `UIBlur`.
pub fn class() -> ClassToken(Instance(UIBlur)) {
  types.class_token("UIBlur")
}

/// Creates a new `UIBlur` instance.
@external(javascript, "roblox:new", "UIBlur")
pub fn new() -> Instance(UIBlur)

/// Reads the `Color` property of `UIBlur`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(UIBlur)) -> Color3

/// Sets the `Color` property of `UIBlur`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(UIBlur), value value: Color3) -> Nil

/// Reads the `Enabled` property of `UIBlur`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(UIBlur)) -> Bool

/// Sets the `Enabled` property of `UIBlur`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(UIBlur), value value: Bool) -> Nil

/// Reads the `Strength` property of `UIBlur`.
@external(javascript, "roblox:get", "Strength")
pub fn strength(self: Instance(UIBlur)) -> ui_blur_strength.UIBlurStrength

/// Sets the `Strength` property of `UIBlur`.
@external(javascript, "roblox:set", "Strength")
pub fn set_strength(
  self: Instance(UIBlur),
  value value: ui_blur_strength.UIBlurStrength,
) -> Nil

/// Reads the `Transparency` property of `UIBlur`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(UIBlur)) -> Float

/// Sets the `Transparency` property of `UIBlur`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(self: Instance(UIBlur), value value: Float) -> Nil
