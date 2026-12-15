import roblox/types.{
  type BackendServerScriptService, type ClassToken, type Instance,
}

/// Class token for narrowing values to `BackendServerScriptService`.
pub fn class() -> ClassToken(Instance(BackendServerScriptService)) {
  types.class_token("BackendServerScriptService")
}

/// Returns the `BackendServerScriptService` singleton service.
@external(javascript, "roblox:service", "BackendServerScriptService")
pub fn service() -> Instance(BackendServerScriptService)
