import roblox/types.{
  type BoolValue, type ClassToken, type Connection, type Instance, type Yield,
}

/// Class token for narrowing values to `BoolValue`.
pub fn class() -> ClassToken(Instance(BoolValue)) {
  types.class_token("BoolValue")
}

/// Creates a new `BoolValue` instance.
@external(javascript, "roblox:new", "BoolValue")
pub fn new() -> Instance(BoolValue)

/// Reads the `Value` property of `BoolValue`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(BoolValue)) -> Bool

/// Sets the `Value` property of `BoolValue`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(BoolValue), value value: Bool) -> Nil

/// Connects to the `BoolValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(BoolValue),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `BoolValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(BoolValue),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `BoolValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(BoolValue), yield: Yield) -> Bool
