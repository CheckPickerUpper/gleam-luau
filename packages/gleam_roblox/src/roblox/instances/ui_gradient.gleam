import roblox/enums/gradient_tile_mode
import roblox/enums/gradient_type
import roblox/types.{
  type ClassToken, type ColorSequence, type Instance, type NumberSequence,
  type UIGradient, type Vector2,
}

/// Class token for narrowing values to `UIGradient`.
pub fn class() -> ClassToken(Instance(UIGradient)) {
  types.class_token("UIGradient")
}

/// Creates a new `UIGradient` instance.
@external(javascript, "roblox:new", "UIGradient")
pub fn new() -> Instance(UIGradient)

/// Reads the `Color` property of `UIGradient`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(UIGradient)) -> ColorSequence

/// Sets the `Color` property of `UIGradient`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(UIGradient), value value: ColorSequence) -> Nil

/// Reads the `Enabled` property of `UIGradient`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(UIGradient)) -> Bool

/// Sets the `Enabled` property of `UIGradient`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(UIGradient), value value: Bool) -> Nil

/// Reads the `Offset` property of `UIGradient`.
@external(javascript, "roblox:get", "Offset")
pub fn offset(self: Instance(UIGradient)) -> Vector2

/// Sets the `Offset` property of `UIGradient`.
@external(javascript, "roblox:set", "Offset")
pub fn set_offset(self: Instance(UIGradient), value value: Vector2) -> Nil

/// Reads the `Rotation` property of `UIGradient`.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(self: Instance(UIGradient)) -> Float

/// Sets the `Rotation` property of `UIGradient`.
@external(javascript, "roblox:set", "Rotation")
pub fn set_rotation(self: Instance(UIGradient), value value: Float) -> Nil

/// Reads the `Scale` property of `UIGradient`.
@external(javascript, "roblox:get", "Scale")
pub fn scale(self: Instance(UIGradient)) -> Float

/// Sets the `Scale` property of `UIGradient`.
@external(javascript, "roblox:set", "Scale")
pub fn set_scale(self: Instance(UIGradient), value value: Float) -> Nil

/// Reads the `TileMode` property of `UIGradient`.
@external(javascript, "roblox:get", "TileMode")
pub fn tile_mode(
  self: Instance(UIGradient),
) -> gradient_tile_mode.GradientTileMode

/// Sets the `TileMode` property of `UIGradient`.
@external(javascript, "roblox:set", "TileMode")
pub fn set_tile_mode(
  self: Instance(UIGradient),
  value value: gradient_tile_mode.GradientTileMode,
) -> Nil

/// Reads the `Transparency` property of `UIGradient`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(UIGradient)) -> NumberSequence

/// Sets the `Transparency` property of `UIGradient`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(UIGradient),
  value value: NumberSequence,
) -> Nil

/// Reads the `Type` property of `UIGradient`.
@external(javascript, "roblox:get", "Type")
pub fn type_(self: Instance(UIGradient)) -> gradient_type.GradientType

/// Sets the `Type` property of `UIGradient`.
@external(javascript, "roblox:set", "Type")
pub fn set_type(
  self: Instance(UIGradient),
  value value: gradient_type.GradientType,
) -> Nil
