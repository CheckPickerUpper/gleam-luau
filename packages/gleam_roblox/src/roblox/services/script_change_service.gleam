import roblox/types.{type ClassToken, type Instance, type ScriptChangeService}

/// Class token for narrowing values to `ScriptChangeService`.
pub fn class() -> ClassToken(Instance(ScriptChangeService)) {
  types.class_token("ScriptChangeService")
}

/// Returns the `ScriptChangeService` singleton service.
@external(javascript, "roblox:service", "ScriptChangeService")
pub fn service() -> Instance(ScriptChangeService)
