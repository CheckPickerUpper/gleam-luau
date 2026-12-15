import roblox/types.{
  type ClassToken, type DebuggablePluginWatcher, type Instance,
}

/// Class token for narrowing values to `DebuggablePluginWatcher`.
pub fn class() -> ClassToken(Instance(DebuggablePluginWatcher)) {
  types.class_token("DebuggablePluginWatcher")
}

/// Returns the `DebuggablePluginWatcher` singleton service.
@external(javascript, "roblox:service", "DebuggablePluginWatcher")
pub fn service() -> Instance(DebuggablePluginWatcher)
