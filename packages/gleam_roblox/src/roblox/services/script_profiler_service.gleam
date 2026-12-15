import roblox/types.{type ClassToken, type Instance, type ScriptProfilerService}

/// Class token for narrowing values to `ScriptProfilerService`.
pub fn class() -> ClassToken(Instance(ScriptProfilerService)) {
  types.class_token("ScriptProfilerService")
}

/// Returns the `ScriptProfilerService` singleton service.
@external(javascript, "roblox:service", "ScriptProfilerService")
pub fn service() -> Instance(ScriptProfilerService)
