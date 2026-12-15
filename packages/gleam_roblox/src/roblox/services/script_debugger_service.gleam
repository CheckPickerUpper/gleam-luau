import roblox/types.{type ClassToken, type Instance, type ScriptDebuggerService}

/// Class token for narrowing values to `ScriptDebuggerService`.
pub fn class() -> ClassToken(Instance(ScriptDebuggerService)) {
  types.class_token("ScriptDebuggerService")
}

/// Returns the `ScriptDebuggerService` singleton service.
@external(javascript, "roblox:service", "ScriptDebuggerService")
pub fn service() -> Instance(ScriptDebuggerService)
