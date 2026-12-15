import roblox/enums/fill_direction
import roblox/enums/horizontal_alignment
import roblox/enums/sort_order
import roblox/enums/vertical_alignment
import roblox/types.{
  type ClassToken, type Instance, type UIGridStyleLayout, type Unknown,
  type Vector2,
}

/// Class token for narrowing values to `UIGridStyleLayout`.
pub fn class() -> ClassToken(Instance(UIGridStyleLayout(Unknown))) {
  types.class_token("UIGridStyleLayout")
}

/// Reads the `AbsoluteContentSize` property of `UIGridStyleLayout`.
@external(javascript, "roblox:get", "AbsoluteContentSize")
pub fn absolute_content_size(self: Instance(UIGridStyleLayout(sub))) -> Vector2

/// Reads the `FillDirection` property of `UIGridStyleLayout`.
@external(javascript, "roblox:get", "FillDirection")
pub fn fill_direction(
  self: Instance(UIGridStyleLayout(sub)),
) -> fill_direction.FillDirection

/// Sets the `FillDirection` property of `UIGridStyleLayout`.
@external(javascript, "roblox:set", "FillDirection")
pub fn set_fill_direction(
  self: Instance(UIGridStyleLayout(sub)),
  value value: fill_direction.FillDirection,
) -> Nil

/// Reads the `HorizontalAlignment` property of `UIGridStyleLayout`.
@external(javascript, "roblox:get", "HorizontalAlignment")
pub fn horizontal_alignment(
  self: Instance(UIGridStyleLayout(sub)),
) -> horizontal_alignment.HorizontalAlignment

/// Sets the `HorizontalAlignment` property of `UIGridStyleLayout`.
@external(javascript, "roblox:set", "HorizontalAlignment")
pub fn set_horizontal_alignment(
  self: Instance(UIGridStyleLayout(sub)),
  value value: horizontal_alignment.HorizontalAlignment,
) -> Nil

/// Reads the `SortOrder` property of `UIGridStyleLayout`.
@external(javascript, "roblox:get", "SortOrder")
pub fn sort_order(
  self: Instance(UIGridStyleLayout(sub)),
) -> sort_order.SortOrder

/// Sets the `SortOrder` property of `UIGridStyleLayout`.
@external(javascript, "roblox:set", "SortOrder")
pub fn set_sort_order(
  self: Instance(UIGridStyleLayout(sub)),
  value value: sort_order.SortOrder,
) -> Nil

/// Reads the `VerticalAlignment` property of `UIGridStyleLayout`.
@external(javascript, "roblox:get", "VerticalAlignment")
pub fn vertical_alignment(
  self: Instance(UIGridStyleLayout(sub)),
) -> vertical_alignment.VerticalAlignment

/// Sets the `VerticalAlignment` property of `UIGridStyleLayout`.
@external(javascript, "roblox:set", "VerticalAlignment")
pub fn set_vertical_alignment(
  self: Instance(UIGridStyleLayout(sub)),
  value value: vertical_alignment.VerticalAlignment,
) -> Nil
