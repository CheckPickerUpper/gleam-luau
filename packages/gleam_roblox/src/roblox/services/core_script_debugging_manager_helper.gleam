import roblox/types.{
  type ClassToken, type CoreScriptDebuggingManagerHelper, type Instance,
}

/// Class token for narrowing values to `CoreScriptDebuggingManagerHelper`.
pub fn class() -> ClassToken(Instance(CoreScriptDebuggingManagerHelper)) {
  types.class_token("CoreScriptDebuggingManagerHelper")
}

/// Returns the `CoreScriptDebuggingManagerHelper` singleton service.
@external(javascript, "roblox:service", "CoreScriptDebuggingManagerHelper")
pub fn service() -> Instance(CoreScriptDebuggingManagerHelper)
