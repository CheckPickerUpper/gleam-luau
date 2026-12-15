import roblox/types.{
  type ClassToken, type Instance, type StudioScriptDebugEventListener,
}

/// Class token for narrowing values to `StudioScriptDebugEventListener`.
pub fn class() -> ClassToken(Instance(StudioScriptDebugEventListener)) {
  types.class_token("StudioScriptDebugEventListener")
}

/// Returns the `StudioScriptDebugEventListener` singleton service.
@external(javascript, "roblox:service", "StudioScriptDebugEventListener")
pub fn service() -> Instance(StudioScriptDebugEventListener)
