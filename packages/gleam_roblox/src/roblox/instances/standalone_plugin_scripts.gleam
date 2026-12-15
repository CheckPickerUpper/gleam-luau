import roblox/types.{
  type ClassToken, type Instance, type StandalonePluginScripts,
}

/// Class token for narrowing values to `StandalonePluginScripts`.
pub fn class() -> ClassToken(Instance(StandalonePluginScripts)) {
  types.class_token("StandalonePluginScripts")
}

/// Creates a new `StandalonePluginScripts` instance.
@external(javascript, "roblox:new", "StandalonePluginScripts")
pub fn new() -> Instance(StandalonePluginScripts)
