import roblox/types.{
  type ClassToken, type DebuggerConnectionManager, type Instance,
}

/// Class token for narrowing values to `DebuggerConnectionManager`.
pub fn class() -> ClassToken(Instance(DebuggerConnectionManager)) {
  types.class_token("DebuggerConnectionManager")
}

/// Returns the `DebuggerConnectionManager` singleton service.
@external(javascript, "roblox:service", "DebuggerConnectionManager")
pub fn service() -> Instance(DebuggerConnectionManager)
