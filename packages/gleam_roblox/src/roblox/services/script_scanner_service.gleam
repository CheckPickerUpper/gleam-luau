import roblox/types.{type ClassToken, type Instance, type ScriptScannerService}

/// Class token for narrowing values to `ScriptScannerService`.
pub fn class() -> ClassToken(Instance(ScriptScannerService)) {
  types.class_token("ScriptScannerService")
}

/// Returns the `ScriptScannerService` singleton service.
@external(javascript, "roblox:service", "ScriptScannerService")
pub fn service() -> Instance(ScriptScannerService)
