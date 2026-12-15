import roblox/types.{type ClassToken, type Instance, type LiveScriptingService}

/// Class token for narrowing values to `LiveScriptingService`.
pub fn class() -> ClassToken(Instance(LiveScriptingService)) {
  types.class_token("LiveScriptingService")
}

/// Returns the `LiveScriptingService` singleton service.
@external(javascript, "roblox:service", "LiveScriptingService")
pub fn service() -> Instance(LiveScriptingService)
