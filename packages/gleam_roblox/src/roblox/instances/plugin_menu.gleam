import roblox/types.{type ClassToken, type Instance, type PluginMenu}

/// Class token for narrowing values to `PluginMenu`.
pub fn class() -> ClassToken(Instance(PluginMenu)) {
  types.class_token("PluginMenu")
}

/// Reads the `Icon` property of `PluginMenu`.
@external(javascript, "roblox:get", "Icon")
pub fn icon(self: Instance(PluginMenu)) -> String

/// Sets the `Icon` property of `PluginMenu`.
@external(javascript, "roblox:set", "Icon")
pub fn set_icon(self: Instance(PluginMenu), value value: String) -> Nil

/// Reads the `Title` property of `PluginMenu`.
@external(javascript, "roblox:get", "Title")
pub fn title(self: Instance(PluginMenu)) -> String

/// Sets the `Title` property of `PluginMenu`.
@external(javascript, "roblox:set", "Title")
pub fn set_title(self: Instance(PluginMenu), value value: String) -> Nil
