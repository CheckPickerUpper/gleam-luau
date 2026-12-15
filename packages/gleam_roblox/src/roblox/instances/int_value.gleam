import roblox/types.{
  type ClassToken, type Connection, type Instance, type IntValue, type Yield,
}

/// Class token for narrowing values to `IntValue`.
pub fn class() -> ClassToken(Instance(IntValue)) {
  types.class_token("IntValue")
}

/// Creates a new `IntValue` instance.
@external(javascript, "roblox:new", "IntValue")
pub fn new() -> Instance(IntValue)

/// Reads the `Value` property of `IntValue`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(IntValue)) -> Int

/// Sets the `Value` property of `IntValue`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(IntValue), value value: Int) -> Nil

/// Connects to the `IntValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(IntValue),
  notify: fn(Int) -> Nil,
) -> Connection

/// Connects once to the `IntValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(IntValue),
  notify: fn(Int) -> Nil,
) -> Connection

/// Yields until `IntValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(IntValue), yield: Yield) -> Int
