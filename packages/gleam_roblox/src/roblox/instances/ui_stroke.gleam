import roblox/enums/apply_stroke_mode
import roblox/enums/border_stroke_position
import roblox/enums/line_join_mode
import roblox/enums/stroke_sizing_mode
import roblox/types.{
  type ClassToken, type Color3, type Instance, type UDim, type UIStroke,
}

/// Class token for narrowing values to `UIStroke`.
pub fn class() -> ClassToken(Instance(UIStroke)) {
  types.class_token("UIStroke")
}

/// Creates a new `UIStroke` instance.
@external(javascript, "roblox:new", "UIStroke")
pub fn new() -> Instance(UIStroke)

/// Reads the `ApplyStrokeMode` property of `UIStroke`.
@external(javascript, "roblox:get", "ApplyStrokeMode")
pub fn apply_stroke_mode(
  self: Instance(UIStroke),
) -> apply_stroke_mode.ApplyStrokeMode

/// Sets the `ApplyStrokeMode` property of `UIStroke`.
@external(javascript, "roblox:set", "ApplyStrokeMode")
pub fn set_apply_stroke_mode(
  self: Instance(UIStroke),
  value value: apply_stroke_mode.ApplyStrokeMode,
) -> Nil

/// Reads the `BorderOffset` property of `UIStroke`.
@external(javascript, "roblox:get", "BorderOffset")
pub fn border_offset(self: Instance(UIStroke)) -> UDim

/// Sets the `BorderOffset` property of `UIStroke`.
@external(javascript, "roblox:set", "BorderOffset")
pub fn set_border_offset(self: Instance(UIStroke), value value: UDim) -> Nil

/// Reads the `BorderStrokePosition` property of `UIStroke`.
@external(javascript, "roblox:get", "BorderStrokePosition")
pub fn border_stroke_position(
  self: Instance(UIStroke),
) -> border_stroke_position.BorderStrokePosition

/// Sets the `BorderStrokePosition` property of `UIStroke`.
@external(javascript, "roblox:set", "BorderStrokePosition")
pub fn set_border_stroke_position(
  self: Instance(UIStroke),
  value value: border_stroke_position.BorderStrokePosition,
) -> Nil

/// Reads the `Color` property of `UIStroke`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(UIStroke)) -> Color3

/// Sets the `Color` property of `UIStroke`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(self: Instance(UIStroke), value value: Color3) -> Nil

/// Reads the `Enabled` property of `UIStroke`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(UIStroke)) -> Bool

/// Sets the `Enabled` property of `UIStroke`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(UIStroke), value value: Bool) -> Nil

/// Reads the `LineJoinMode` property of `UIStroke`.
@external(javascript, "roblox:get", "LineJoinMode")
pub fn line_join_mode(self: Instance(UIStroke)) -> line_join_mode.LineJoinMode

/// Sets the `LineJoinMode` property of `UIStroke`.
@external(javascript, "roblox:set", "LineJoinMode")
pub fn set_line_join_mode(
  self: Instance(UIStroke),
  value value: line_join_mode.LineJoinMode,
) -> Nil

/// Reads the `StrokeSizingMode` property of `UIStroke`.
@external(javascript, "roblox:get", "StrokeSizingMode")
pub fn stroke_sizing_mode(
  self: Instance(UIStroke),
) -> stroke_sizing_mode.StrokeSizingMode

/// Sets the `StrokeSizingMode` property of `UIStroke`.
@external(javascript, "roblox:set", "StrokeSizingMode")
pub fn set_stroke_sizing_mode(
  self: Instance(UIStroke),
  value value: stroke_sizing_mode.StrokeSizingMode,
) -> Nil

/// Reads the `Thickness` property of `UIStroke`.
@external(javascript, "roblox:get", "Thickness")
pub fn thickness(self: Instance(UIStroke)) -> Float

/// Sets the `Thickness` property of `UIStroke`.
@external(javascript, "roblox:set", "Thickness")
pub fn set_thickness(self: Instance(UIStroke), value value: Float) -> Nil

/// Reads the `Transparency` property of `UIStroke`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(UIStroke)) -> Float

/// Sets the `Transparency` property of `UIStroke`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(self: Instance(UIStroke), value value: Float) -> Nil

/// Reads the `ZIndex` property of `UIStroke`.
@external(javascript, "roblox:get", "ZIndex")
pub fn z_index(self: Instance(UIStroke)) -> Int

/// Sets the `ZIndex` property of `UIStroke`.
@external(javascript, "roblox:set", "ZIndex")
pub fn set_z_index(self: Instance(UIStroke), value value: Int) -> Nil
