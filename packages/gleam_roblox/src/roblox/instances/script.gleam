import roblox/types.{
  type BaseScript, type ClassToken, type Exact, type Instance,
  type ProtectedString, type Script, type Unknown,
}

/// Class token for narrowing values to `Script`.
pub fn class() -> ClassToken(Instance(BaseScript(Script(Unknown)))) {
  types.class_token("Script")
}

/// Creates a new `Script` instance.
@external(javascript, "roblox:new", "Script")
pub fn new() -> Instance(BaseScript(Script(Exact)))

/// Reads the `Source` property of `Script`.
@external(javascript, "roblox:get", "Source")
pub fn source(self: Instance(BaseScript(Script(sub)))) -> ProtectedString

/// Sets the `Source` property of `Script`.
@external(javascript, "roblox:set", "Source")
pub fn set_source(
  self: Instance(BaseScript(Script(sub))),
  value value: ProtectedString,
) -> Nil
