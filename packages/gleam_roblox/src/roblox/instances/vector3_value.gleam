import roblox/types.{
  type ClassToken, type Connection, type Instance, type Vector3,
  type Vector3Value, type Yield,
}

/// Class token for narrowing values to `Vector3Value`.
pub fn class() -> ClassToken(Instance(Vector3Value)) {
  types.class_token("Vector3Value")
}

/// Creates a new `Vector3Value` instance.
@external(javascript, "roblox:new", "Vector3Value")
pub fn new() -> Instance(Vector3Value)

/// Reads the `Value` property of `Vector3Value`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(Vector3Value)) -> Vector3

/// Sets the `Value` property of `Vector3Value`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(Vector3Value), value value: Vector3) -> Nil

/// Connects to the `Vector3Value.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(Vector3Value),
  notify: fn(Vector3) -> Nil,
) -> Connection

/// Connects once to the `Vector3Value.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(Vector3Value),
  notify: fn(Vector3) -> Nil,
) -> Connection

/// Yields until `Vector3Value.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(Vector3Value), yield: Yield) -> Vector3
