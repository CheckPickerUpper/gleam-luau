import roblox/types.{type ClassToken, type DebuggerUIService, type Instance}

/// Class token for narrowing values to `DebuggerUIService`.
pub fn class() -> ClassToken(Instance(DebuggerUIService)) {
  types.class_token("DebuggerUIService")
}

/// Returns the `DebuggerUIService` singleton service.
@external(javascript, "roblox:service", "DebuggerUIService")
pub fn service() -> Instance(DebuggerUIService)
