import roblox/types.{
  type ClassToken, type Instance, type ModuleScript, type ProtectedString,
}

/// Class token for narrowing values to `ModuleScript`.
pub fn class() -> ClassToken(Instance(ModuleScript)) {
  types.class_token("ModuleScript")
}

/// Creates a new `ModuleScript` instance.
@external(javascript, "roblox:new", "ModuleScript")
pub fn new() -> Instance(ModuleScript)

/// Reads the `Source` property of `ModuleScript`.
@external(javascript, "roblox:get", "Source")
pub fn source(self: Instance(ModuleScript)) -> ProtectedString

/// Sets the `Source` property of `ModuleScript`.
@external(javascript, "roblox:set", "Source")
pub fn set_source(
  self: Instance(ModuleScript),
  value value: ProtectedString,
) -> Nil
