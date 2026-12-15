import roblox/types.{type ClassToken, type Instance, type PluginCapabilities}

/// Class token for narrowing values to `PluginCapabilities`.
pub fn class() -> ClassToken(Instance(PluginCapabilities)) {
  types.class_token("PluginCapabilities")
}

/// Creates a new `PluginCapabilities` instance.
@external(javascript, "roblox:new", "PluginCapabilities")
pub fn new() -> Instance(PluginCapabilities)
