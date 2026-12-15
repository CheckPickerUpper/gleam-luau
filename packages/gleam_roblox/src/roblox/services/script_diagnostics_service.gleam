import roblox/types.{
  type ClassToken, type Instance, type ScriptDiagnosticsService,
}

/// Class token for narrowing values to `ScriptDiagnosticsService`.
pub fn class() -> ClassToken(Instance(ScriptDiagnosticsService)) {
  types.class_token("ScriptDiagnosticsService")
}

/// Returns the `ScriptDiagnosticsService` singleton service.
@external(javascript, "roblox:service", "ScriptDiagnosticsService")
pub fn service() -> Instance(ScriptDiagnosticsService)
