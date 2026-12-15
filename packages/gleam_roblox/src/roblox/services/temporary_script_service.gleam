import roblox/types.{type ClassToken, type Instance, type TemporaryScriptService}

/// Class token for narrowing values to `TemporaryScriptService`.
pub fn class() -> ClassToken(Instance(TemporaryScriptService)) {
  types.class_token("TemporaryScriptService")
}

/// Returns the `TemporaryScriptService` singleton service.
@external(javascript, "roblox:service", "TemporaryScriptService")
pub fn service() -> Instance(TemporaryScriptService)
