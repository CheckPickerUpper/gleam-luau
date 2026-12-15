import roblox/enums/item_line_alignment
import roblox/enums/ui_flex_alignment
import roblox/types.{
  type ClassToken, type Instance, type UDim, type UIGridStyleLayout,
  type UIListLayout,
}

/// Class token for narrowing values to `UIListLayout`.
pub fn class() -> ClassToken(Instance(UIGridStyleLayout(UIListLayout))) {
  types.class_token("UIListLayout")
}

/// Creates a new `UIListLayout` instance.
@external(javascript, "roblox:new", "UIListLayout")
pub fn new() -> Instance(UIGridStyleLayout(UIListLayout))

/// Reads the `HorizontalFlex` property of `UIListLayout`.
@external(javascript, "roblox:get", "HorizontalFlex")
pub fn horizontal_flex(
  self: Instance(UIGridStyleLayout(UIListLayout)),
) -> ui_flex_alignment.UIFlexAlignment

/// Sets the `HorizontalFlex` property of `UIListLayout`.
@external(javascript, "roblox:set", "HorizontalFlex")
pub fn set_horizontal_flex(
  self: Instance(UIGridStyleLayout(UIListLayout)),
  value value: ui_flex_alignment.UIFlexAlignment,
) -> Nil

/// Reads the `ItemLineAlignment` property of `UIListLayout`.
@external(javascript, "roblox:get", "ItemLineAlignment")
pub fn item_line_alignment(
  self: Instance(UIGridStyleLayout(UIListLayout)),
) -> item_line_alignment.ItemLineAlignment

/// Sets the `ItemLineAlignment` property of `UIListLayout`.
@external(javascript, "roblox:set", "ItemLineAlignment")
pub fn set_item_line_alignment(
  self: Instance(UIGridStyleLayout(UIListLayout)),
  value value: item_line_alignment.ItemLineAlignment,
) -> Nil

/// Reads the `Padding` property of `UIListLayout`.
@external(javascript, "roblox:get", "Padding")
pub fn padding(self: Instance(UIGridStyleLayout(UIListLayout))) -> UDim

/// Sets the `Padding` property of `UIListLayout`.
@external(javascript, "roblox:set", "Padding")
pub fn set_padding(
  self: Instance(UIGridStyleLayout(UIListLayout)),
  value value: UDim,
) -> Nil

/// Reads the `VerticalFlex` property of `UIListLayout`.
@external(javascript, "roblox:get", "VerticalFlex")
pub fn vertical_flex(
  self: Instance(UIGridStyleLayout(UIListLayout)),
) -> ui_flex_alignment.UIFlexAlignment

/// Sets the `VerticalFlex` property of `UIListLayout`.
@external(javascript, "roblox:set", "VerticalFlex")
pub fn set_vertical_flex(
  self: Instance(UIGridStyleLayout(UIListLayout)),
  value value: ui_flex_alignment.UIFlexAlignment,
) -> Nil

/// Reads the `Wraps` property of `UIListLayout`.
@external(javascript, "roblox:get", "Wraps")
pub fn wraps(self: Instance(UIGridStyleLayout(UIListLayout))) -> Bool

/// Sets the `Wraps` property of `UIListLayout`.
@external(javascript, "roblox:set", "Wraps")
pub fn set_wraps(
  self: Instance(UIGridStyleLayout(UIListLayout)),
  value value: Bool,
) -> Nil
