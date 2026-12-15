import roblox/types.{
  type BrickColor, type BrickColorValue, type ClassToken, type Connection,
  type Instance, type Yield,
}

/// Class token for narrowing values to `BrickColorValue`.
pub fn class() -> ClassToken(Instance(BrickColorValue)) {
  types.class_token("BrickColorValue")
}

/// Creates a new `BrickColorValue` instance.
@external(javascript, "roblox:new", "BrickColorValue")
pub fn new() -> Instance(BrickColorValue)

/// Reads the `Value` property of `BrickColorValue`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(BrickColorValue)) -> BrickColor

/// Sets the `Value` property of `BrickColorValue`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(
  self: Instance(BrickColorValue),
  value value: BrickColor,
) -> Nil

/// Connects to the `BrickColorValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(BrickColorValue),
  notify: fn(BrickColor) -> Nil,
) -> Connection

/// Connects once to the `BrickColorValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(BrickColorValue),
  notify: fn(BrickColor) -> Nil,
) -> Connection

/// Yields until `BrickColorValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(BrickColorValue), yield: Yield) -> BrickColor
