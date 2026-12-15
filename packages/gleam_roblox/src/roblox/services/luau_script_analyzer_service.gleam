import roblox/types.{
  type ClassToken, type Instance, type LuauScriptAnalyzerService,
}

/// Class token for narrowing values to `LuauScriptAnalyzerService`.
pub fn class() -> ClassToken(Instance(LuauScriptAnalyzerService)) {
  types.class_token("LuauScriptAnalyzerService")
}

/// Returns the `LuauScriptAnalyzerService` singleton service.
@external(javascript, "roblox:service", "LuauScriptAnalyzerService")
pub fn service() -> Instance(LuauScriptAnalyzerService)
