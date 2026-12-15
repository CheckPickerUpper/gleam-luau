import roblox/enums/item_line_alignment
import roblox/enums/ui_flex_mode
import roblox/types.{type ClassToken, type Instance, type UIFlexItem}

/// Class token for narrowing values to `UIFlexItem`.
pub fn class() -> ClassToken(Instance(UIFlexItem)) {
  types.class_token("UIFlexItem")
}

/// Creates a new `UIFlexItem` instance.
@external(javascript, "roblox:new", "UIFlexItem")
pub fn new() -> Instance(UIFlexItem)

/// Reads the `FlexMode` property of `UIFlexItem`.
@external(javascript, "roblox:get", "FlexMode")
pub fn flex_mode(self: Instance(UIFlexItem)) -> ui_flex_mode.UIFlexMode

/// Sets the `FlexMode` property of `UIFlexItem`.
@external(javascript, "roblox:set", "FlexMode")
pub fn set_flex_mode(
  self: Instance(UIFlexItem),
  value value: ui_flex_mode.UIFlexMode,
) -> Nil

/// Reads the `GrowRatio` property of `UIFlexItem`.
@external(javascript, "roblox:get", "GrowRatio")
pub fn grow_ratio(self: Instance(UIFlexItem)) -> Float

/// Sets the `GrowRatio` property of `UIFlexItem`.
@external(javascript, "roblox:set", "GrowRatio")
pub fn set_grow_ratio(self: Instance(UIFlexItem), value value: Float) -> Nil

/// Reads the `ItemLineAlignment` property of `UIFlexItem`.
@external(javascript, "roblox:get", "ItemLineAlignment")
pub fn item_line_alignment(
  self: Instance(UIFlexItem),
) -> item_line_alignment.ItemLineAlignment

/// Sets the `ItemLineAlignment` property of `UIFlexItem`.
@external(javascript, "roblox:set", "ItemLineAlignment")
pub fn set_item_line_alignment(
  self: Instance(UIFlexItem),
  value value: item_line_alignment.ItemLineAlignment,
) -> Nil

/// Reads the `ShrinkRatio` property of `UIFlexItem`.
@external(javascript, "roblox:get", "ShrinkRatio")
pub fn shrink_ratio(self: Instance(UIFlexItem)) -> Float

/// Sets the `ShrinkRatio` property of `UIFlexItem`.
@external(javascript, "roblox:set", "ShrinkRatio")
pub fn set_shrink_ratio(self: Instance(UIFlexItem), value value: Float) -> Nil
