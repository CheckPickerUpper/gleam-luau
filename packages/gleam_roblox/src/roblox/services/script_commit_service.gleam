import roblox/types.{type ClassToken, type Instance, type ScriptCommitService}

/// Class token for narrowing values to `ScriptCommitService`.
pub fn class() -> ClassToken(Instance(ScriptCommitService)) {
  types.class_token("ScriptCommitService")
}

/// Returns the `ScriptCommitService` singleton service.
@external(javascript, "roblox:service", "ScriptCommitService")
pub fn service() -> Instance(ScriptCommitService)
