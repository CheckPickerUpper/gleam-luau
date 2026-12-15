import roblox/types.{
  type ClassToken, type Connection, type Instance, type StringValue, type Yield,
}

/// Class token for narrowing values to `StringValue`.
pub fn class() -> ClassToken(Instance(StringValue)) {
  types.class_token("StringValue")
}

/// Creates a new `StringValue` instance.
@external(javascript, "roblox:new", "StringValue")
pub fn new() -> Instance(StringValue)

/// Reads the `Value` property of `StringValue`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(StringValue)) -> String

/// Sets the `Value` property of `StringValue`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(StringValue), value value: String) -> Nil

/// Connects to the `StringValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(StringValue),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `StringValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(StringValue),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `StringValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(StringValue), yield: Yield) -> String
