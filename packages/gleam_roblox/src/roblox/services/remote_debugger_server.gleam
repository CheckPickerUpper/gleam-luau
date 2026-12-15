import roblox/types.{type ClassToken, type Instance, type RemoteDebuggerServer}

/// Class token for narrowing values to `RemoteDebuggerServer`.
pub fn class() -> ClassToken(Instance(RemoteDebuggerServer)) {
  types.class_token("RemoteDebuggerServer")
}

/// Returns the `RemoteDebuggerServer` singleton service.
@external(javascript, "roblox:service", "RemoteDebuggerServer")
pub fn service() -> Instance(RemoteDebuggerServer)
