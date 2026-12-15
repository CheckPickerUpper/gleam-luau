import roblox/types.{
  type ClassToken, type Instance, type ScriptCloneWatcherHelper,
}

/// Class token for narrowing values to `ScriptCloneWatcherHelper`.
pub fn class() -> ClassToken(Instance(ScriptCloneWatcherHelper)) {
  types.class_token("ScriptCloneWatcherHelper")
}

/// Returns the `ScriptCloneWatcherHelper` singleton service.
@external(javascript, "roblox:service", "ScriptCloneWatcherHelper")
pub fn service() -> Instance(ScriptCloneWatcherHelper)
