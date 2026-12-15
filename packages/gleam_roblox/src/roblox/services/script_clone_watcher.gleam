import roblox/types.{type ClassToken, type Instance, type ScriptCloneWatcher}

/// Class token for narrowing values to `ScriptCloneWatcher`.
pub fn class() -> ClassToken(Instance(ScriptCloneWatcher)) {
  types.class_token("ScriptCloneWatcher")
}

/// Returns the `ScriptCloneWatcher` singleton service.
@external(javascript, "roblox:service", "ScriptCloneWatcher")
pub fn service() -> Instance(ScriptCloneWatcher)
