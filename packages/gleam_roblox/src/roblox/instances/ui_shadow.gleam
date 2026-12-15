import roblox/enums/apply_shadow_mode
import roblox/types.{
  type ClassToken, type Color3, type Instance, type UDim, type UDim2,
  type UIShadow,
}

/// Class token for narrowing values to `UIShadow`.
pub fn class() -> ClassToken(Instance(UIShadow)) {
  types.class_token("UIShadow")
}

/// Creates a new `UIShadow` instance.
@external(javascript, "roblox:new", "UIShadow")
pub fn new() -> Instance(UIShadow)

/// Reads the `BlurRadius` property of `UIShadow`.
@external(javascript, "roblox:get", "BlurRadius")
pub fn blur_radius(self: Instance(UIShadow)) -> UDim

/// Sets the `BlurRadius` property of `UIShadow`.
@external(javascript, "roblox:set", "BlurRadius")
pub fn set_blur_radius(self: Instance(UIShadow), value value: UDim) -> Nil

/// Reads the `Color` property of `UIShadow`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(UIShadow)) -> Color3

/// Sets the `Color` property of `UIShadow`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(UIShadow), value value: Color3) -> Nil

/// Reads the `Enabled` property of `UIShadow`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(UIShadow)) -> Bool

/// Sets the `Enabled` property of `UIShadow`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(UIShadow), value value: Bool) -> Nil

/// Reads the `Inset` property of `UIShadow`.
@external(javascript, "roblox:get", "Inset")
pub fn inset(self: Instance(UIShadow)) -> Bool

/// Sets the `Inset` property of `UIShadow`.
@external(javascript, "roblox:set", "Inset")
pub fn set_inset(self: Instance(UIShadow), value value: Bool) -> Nil

/// Reads the `Mode` property of `UIShadow`.
@external(javascript, "roblox:get", "Mode")
pub fn mode(self: Instance(UIShadow)) -> apply_shadow_mode.ApplyShadowMode

/// Sets the `Mode` property of `UIShadow`.
@external(javascript, "roblox:set", "Mode")
pub fn set_mode(
  self: Instance(UIShadow),
  value value: apply_shadow_mode.ApplyShadowMode,
) -> Nil

/// Reads the `Offset` property of `UIShadow`.
@external(javascript, "roblox:get", "Offset")
pub fn offset(self: Instance(UIShadow)) -> UDim2

/// Sets the `Offset` property of `UIShadow`.
@external(javascript, "roblox:set", "Offset")
pub fn set_offset(self: Instance(UIShadow), value value: UDim2) -> Nil

/// Reads the `ShowBehindParent` property of `UIShadow`.
@external(javascript, "roblox:get", "ShowBehindParent")
pub fn show_behind_parent(self: Instance(UIShadow)) -> Bool

/// Sets the `ShowBehindParent` property of `UIShadow`.
@external(javascript, "roblox:set", "ShowBehindParent")
pub fn set_show_behind_parent(
  self: Instance(UIShadow),
  value value: Bool,
) -> Nil

/// Reads the `Spread` property of `UIShadow`.
@external(javascript, "roblox:get", "Spread")
pub fn spread(self: Instance(UIShadow)) -> UDim2

/// Sets the `Spread` property of `UIShadow`.
@external(javascript, "roblox:set", "Spread")
pub fn set_spread(self: Instance(UIShadow), value value: UDim2) -> Nil

/// Reads the `Transparency` property of `UIShadow`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(UIShadow)) -> Float

/// Sets the `Transparency` property of `UIShadow`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(self: Instance(UIShadow), value value: Float) -> Nil

/// Reads the `ZIndex` property of `UIShadow`.
@external(javascript, "roblox:get", "ZIndex")
pub fn z_index(self: Instance(UIShadow)) -> Int

/// Sets the `ZIndex` property of `UIShadow`.
@external(javascript, "roblox:set", "ZIndex")
pub fn set_z_index(self: Instance(UIShadow), value value: Int) -> Nil
