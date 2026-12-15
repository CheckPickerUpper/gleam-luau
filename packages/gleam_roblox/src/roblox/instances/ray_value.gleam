import roblox/types.{
  type ClassToken, type Connection, type Instance, type Ray, type RayValue,
  type Yield,
}

/// Class token for narrowing values to `RayValue`.
pub fn class() -> ClassToken(Instance(RayValue)) {
  types.class_token("RayValue")
}

/// Creates a new `RayValue` instance.
@external(javascript, "roblox:new", "RayValue")
pub fn new() -> Instance(RayValue)

/// Reads the `Value` property of `RayValue`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(RayValue)) -> Ray

/// Sets the `Value` property of `RayValue`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(RayValue), value value: Ray) -> Nil

/// Connects to the `RayValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(RayValue),
  notify: fn(Ray) -> Nil,
) -> Connection

/// Connects once to the `RayValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(RayValue),
  notify: fn(Ray) -> Nil,
) -> Connection

/// Yields until `RayValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(RayValue), yield: Yield) -> Ray
