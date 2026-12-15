import roblox/enums/safe_area_compatibility
import roblox/enums/screen_insets
import roblox/types.{
  type ClassToken, type GuiBase2d, type Instance, type LayerCollector,
  type ScreenGui,
}

/// Class token for narrowing values to `ScreenGui`.
pub fn class() -> ClassToken(Instance(GuiBase2d(LayerCollector(ScreenGui)))) {
  types.class_token("ScreenGui")
}

/// Creates a new `ScreenGui` instance.
@external(javascript, "roblox:new", "ScreenGui")
pub fn new() -> Instance(GuiBase2d(LayerCollector(ScreenGui)))

/// Reads the `ClipToDeviceSafeArea` property of `ScreenGui`.
@external(javascript, "roblox:get", "ClipToDeviceSafeArea")
pub fn clip_to_device_safe_area(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
) -> Bool

/// Sets the `ClipToDeviceSafeArea` property of `ScreenGui`.
@external(javascript, "roblox:set", "ClipToDeviceSafeArea")
pub fn set_clip_to_device_safe_area(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
  value value: Bool,
) -> Nil

/// Reads the `DisplayOrder` property of `ScreenGui`.
@external(javascript, "roblox:get", "DisplayOrder")
pub fn display_order(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
) -> Int

/// Sets the `DisplayOrder` property of `ScreenGui`.
@external(javascript, "roblox:set", "DisplayOrder")
pub fn set_display_order(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
  value value: Int,
) -> Nil

/// Reads the `IgnoreGuiInset` property of `ScreenGui`.
@external(javascript, "roblox:get", "IgnoreGuiInset")
pub fn ignore_gui_inset(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
) -> Bool

/// Sets the `IgnoreGuiInset` property of `ScreenGui`.
@external(javascript, "roblox:set", "IgnoreGuiInset")
pub fn set_ignore_gui_inset(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
  value value: Bool,
) -> Nil

/// Reads the `SafeAreaCompatibility` property of `ScreenGui`.
@external(javascript, "roblox:get", "SafeAreaCompatibility")
pub fn safe_area_compatibility(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
) -> safe_area_compatibility.SafeAreaCompatibility

/// Sets the `SafeAreaCompatibility` property of `ScreenGui`.
@external(javascript, "roblox:set", "SafeAreaCompatibility")
pub fn set_safe_area_compatibility(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
  value value: safe_area_compatibility.SafeAreaCompatibility,
) -> Nil

/// Reads the `ScreenInsets` property of `ScreenGui`.
@external(javascript, "roblox:get", "ScreenInsets")
pub fn screen_insets(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
) -> screen_insets.ScreenInsets

/// Sets the `ScreenInsets` property of `ScreenGui`.
@external(javascript, "roblox:set", "ScreenInsets")
pub fn set_screen_insets(
  self: Instance(GuiBase2d(LayerCollector(ScreenGui))),
  value value: screen_insets.ScreenInsets,
) -> Nil
