import roblox/types.{type ClassToken, type Instance, type ScriptEditorService}

/// Class token for narrowing values to `ScriptEditorService`.
pub fn class() -> ClassToken(Instance(ScriptEditorService)) {
  types.class_token("ScriptEditorService")
}

/// Returns the `ScriptEditorService` singleton service.
@external(javascript, "roblox:service", "ScriptEditorService")
pub fn service() -> Instance(ScriptEditorService)
