import roblox/types.{type ClassToken, type Instance, type RuntimeScriptService}

/// Class token for narrowing values to `RuntimeScriptService`.
pub fn class() -> ClassToken(Instance(RuntimeScriptService)) {
  types.class_token("RuntimeScriptService")
}

/// Returns the `RuntimeScriptService` singleton service.
@external(javascript, "roblox:service", "RuntimeScriptService")
pub fn service() -> Instance(RuntimeScriptService)
