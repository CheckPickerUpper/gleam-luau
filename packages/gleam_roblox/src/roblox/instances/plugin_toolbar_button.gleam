import roblox/types.{
  type ClassToken, type ContentId, type Instance, type PluginToolbarButton,
}

/// Class token for narrowing values to `PluginToolbarButton`.
pub fn class() -> ClassToken(Instance(PluginToolbarButton)) {
  types.class_token("PluginToolbarButton")
}

/// Reads the `ClickableWhenViewportHidden` property of `PluginToolbarButton`.
@external(javascript, "roblox:get", "ClickableWhenViewportHidden")
pub fn clickable_when_viewport_hidden(
  self: Instance(PluginToolbarButton),
) -> Bool

/// Sets the `ClickableWhenViewportHidden` property of `PluginToolbarButton`.
@external(javascript, "roblox:set", "ClickableWhenViewportHidden")
pub fn set_clickable_when_viewport_hidden(
  self: Instance(PluginToolbarButton),
  value value: Bool,
) -> Nil

/// Reads the `Enabled` property of `PluginToolbarButton`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(PluginToolbarButton)) -> Bool

/// Sets the `Enabled` property of `PluginToolbarButton`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(PluginToolbarButton),
  value value: Bool,
) -> Nil

/// Reads the `Icon` property of `PluginToolbarButton`.
@external(javascript, "roblox:get", "Icon")
pub fn icon(self: Instance(PluginToolbarButton)) -> ContentId

/// Sets the `Icon` property of `PluginToolbarButton`.
@external(javascript, "roblox:set", "Icon")
pub fn set_icon(
  self: Instance(PluginToolbarButton),
  value value: ContentId,
) -> Nil
