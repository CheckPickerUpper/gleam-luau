import roblox/types.{type ClassToken, type InputContext, type Instance}

/// Class token for narrowing values to `InputContext`.
pub fn class() -> ClassToken(Instance(InputContext)) {
  types.class_token("InputContext")
}

/// Creates a new `InputContext` instance.
@external(javascript, "roblox:new", "InputContext")
pub fn new() -> Instance(InputContext)

/// Reads the `Enabled` property of `InputContext`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(InputContext)) -> Bool

/// Sets the `Enabled` property of `InputContext`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(InputContext), value value: Bool) -> Nil

/// Reads the `Priority` property of `InputContext`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(self: Instance(InputContext)) -> Int

/// Sets the `Priority` property of `InputContext`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(self: Instance(InputContext), value value: Int) -> Nil

/// Reads the `Sink` property of `InputContext`.
@external(javascript, "roblox:get", "Sink")
pub fn sink(self: Instance(InputContext)) -> Bool

/// Sets the `Sink` property of `InputContext`.
@external(javascript, "roblox:set", "Sink")
pub fn set_sink(self: Instance(InputContext), value value: Bool) -> Nil
