import roblox/types.{
  type ClassToken, type Connection, type Instance, type NumberValue, type Yield,
}

/// Class token for narrowing values to `NumberValue`.
pub fn class() -> ClassToken(Instance(NumberValue)) {
  types.class_token("NumberValue")
}

/// Creates a new `NumberValue` instance.
@external(javascript, "roblox:new", "NumberValue")
pub fn new() -> Instance(NumberValue)

/// Reads the `Value` property of `NumberValue`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(NumberValue)) -> Float

/// Sets the `Value` property of `NumberValue`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(NumberValue), value value: Float) -> Nil

/// Connects to the `NumberValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(NumberValue),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `NumberValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(NumberValue),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `NumberValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(NumberValue), yield: Yield) -> Float
