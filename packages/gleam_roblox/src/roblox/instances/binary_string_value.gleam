import roblox/types.{
  type BinaryString, type BinaryStringValue, type ClassToken, type Connection,
  type Instance, type Yield,
}

/// Class token for narrowing values to `BinaryStringValue`.
pub fn class() -> ClassToken(Instance(BinaryStringValue)) {
  types.class_token("BinaryStringValue")
}

/// Creates a new `BinaryStringValue` instance.
@external(javascript, "roblox:new", "BinaryStringValue")
pub fn new() -> Instance(BinaryStringValue)

/// Connects to the `BinaryStringValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(BinaryStringValue),
  notify: fn(BinaryString) -> Nil,
) -> Connection

/// Connects once to the `BinaryStringValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(BinaryStringValue),
  notify: fn(BinaryString) -> Nil,
) -> Connection

/// Yields until `BinaryStringValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(
  self: Instance(BinaryStringValue),
  yield: Yield,
) -> BinaryString
