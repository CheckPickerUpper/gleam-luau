import roblox/types.{
  type BaseScript, type ClassToken, type Instance, type LocalScript, type Script,
}

/// Class token for narrowing values to `LocalScript`.
pub fn class() -> ClassToken(Instance(BaseScript(Script(LocalScript)))) {
  types.class_token("LocalScript")
}

/// Creates a new `LocalScript` instance.
@external(javascript, "roblox:new", "LocalScript")
pub fn new() -> Instance(BaseScript(Script(LocalScript)))
