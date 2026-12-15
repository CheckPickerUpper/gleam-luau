import roblox/types.{
  type ClassToken, type CrossDMScriptChangeListener, type Instance,
}

/// Class token for narrowing values to `CrossDMScriptChangeListener`.
pub fn class() -> ClassToken(Instance(CrossDMScriptChangeListener)) {
  types.class_token("CrossDMScriptChangeListener")
}

/// Returns the `CrossDMScriptChangeListener` singleton service.
@external(javascript, "roblox:service", "CrossDMScriptChangeListener")
pub fn service() -> Instance(CrossDMScriptChangeListener)
