import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Connection, type Instance, type ObjectValue,
  type Unknown, type Yield,
}

/// Class token for narrowing values to `ObjectValue`.
pub fn class() -> ClassToken(Instance(ObjectValue)) {
  types.class_token("ObjectValue")
}

/// Creates a new `ObjectValue` instance.
@external(javascript, "roblox:new", "ObjectValue")
pub fn new() -> Instance(ObjectValue)

/// Reads the `Value` property of `ObjectValue`.
@external(javascript, "roblox:get_option", "Value")
pub fn value(self: Instance(ObjectValue)) -> Option(Instance(Unknown))

/// Sets the `Value` property of `ObjectValue`.
@external(javascript, "roblox:set_option", "Value")
pub fn set_value(
  self: Instance(ObjectValue),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Connects to the `ObjectValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(ObjectValue),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ObjectValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(ObjectValue),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ObjectValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(
  self: Instance(ObjectValue),
  yield: Yield,
) -> Instance(Unknown)
