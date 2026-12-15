import gleam/option.{type Option}
import roblox/enums/highlight_depth_mode
import roblox/types.{
  type ClassToken, type Color3, type Highlight, type Instance, type Unknown,
}

/// Class token for narrowing values to `Highlight`.
pub fn class() -> ClassToken(Instance(Highlight)) {
  types.class_token("Highlight")
}

/// Creates a new `Highlight` instance.
@external(javascript, "roblox:new", "Highlight")
pub fn new() -> Instance(Highlight)

/// Reads the `Adornee` property of `Highlight`.
@external(javascript, "roblox:get_option", "Adornee")
pub fn adornee(self: Instance(Highlight)) -> Option(Instance(Unknown))

/// Sets the `Adornee` property of `Highlight`.
@external(javascript, "roblox:set_option", "Adornee")
pub fn set_adornee(
  self: Instance(Highlight),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `DepthMode` property of `Highlight`.
@external(javascript, "roblox:get", "DepthMode")
pub fn depth_mode(
  self: Instance(Highlight),
) -> highlight_depth_mode.HighlightDepthMode

/// Sets the `DepthMode` property of `Highlight`.
@external(javascript, "roblox:set", "DepthMode")
pub fn set_depth_mode(
  self: Instance(Highlight),
  value value: highlight_depth_mode.HighlightDepthMode,
) -> Nil

/// Reads the `Enabled` property of `Highlight`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(Highlight)) -> Bool

/// Sets the `Enabled` property of `Highlight`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(Highlight), value value: Bool) -> Nil

/// Reads the `FillColor` property of `Highlight`.
@external(javascript, "roblox:get", "FillColor")
pub fn fill_color(self: Instance(Highlight)) -> Color3

/// Sets the `FillColor` property of `Highlight`.
@external(javascript, "roblox:set", "FillColor")
pub fn set_fill_color(self: Instance(Highlight), value value: Color3) -> Nil

/// Reads the `FillTransparency` property of `Highlight`.
@external(javascript, "roblox:get", "FillTransparency")
pub fn fill_transparency(self: Instance(Highlight)) -> Float

/// Sets the `FillTransparency` property of `Highlight`.
@external(javascript, "roblox:set", "FillTransparency")
pub fn set_fill_transparency(
  self: Instance(Highlight),
  value value: Float,
) -> Nil

/// Reads the `OutlineColor` property of `Highlight`.
@external(javascript, "roblox:get", "OutlineColor")
pub fn outline_color(self: Instance(Highlight)) -> Color3

/// Sets the `OutlineColor` property of `Highlight`.
@external(javascript, "roblox:set", "OutlineColor")
pub fn set_outline_color(self: Instance(Highlight), value value: Color3) -> Nil

/// Reads the `OutlineTransparency` property of `Highlight`.
@external(javascript, "roblox:get", "OutlineTransparency")
pub fn outline_transparency(self: Instance(Highlight)) -> Float

/// Sets the `OutlineTransparency` property of `Highlight`.
@external(javascript, "roblox:set", "OutlineTransparency")
pub fn set_outline_transparency(
  self: Instance(Highlight),
  value value: Float,
) -> Nil
