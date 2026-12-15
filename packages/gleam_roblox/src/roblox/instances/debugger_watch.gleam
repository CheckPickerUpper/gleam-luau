import roblox/types.{type ClassToken, type DebuggerWatch, type Instance}

/// Class token for narrowing values to `DebuggerWatch`.
pub fn class() -> ClassToken(Instance(DebuggerWatch)) {
  types.class_token("DebuggerWatch")
}

/// Creates a new `DebuggerWatch` instance.
@external(javascript, "roblox:new", "DebuggerWatch")
pub fn new() -> Instance(DebuggerWatch)

/// Reads the `Expression` property of `DebuggerWatch`.
@external(javascript, "roblox:get", "Expression")
pub fn expression(self: Instance(DebuggerWatch)) -> String

/// Sets the `Expression` property of `DebuggerWatch`.
@external(javascript, "roblox:set", "Expression")
pub fn set_expression(self: Instance(DebuggerWatch), value value: String) -> Nil
