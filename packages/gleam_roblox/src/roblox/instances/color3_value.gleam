import roblox/types.{
  type ClassToken, type Color3, type Color3Value, type Connection, type Instance,
  type Yield,
}

/// Class token for narrowing values to `Color3Value`.
pub fn class() -> ClassToken(Instance(Color3Value)) {
  types.class_token("Color3Value")
}

/// Creates a new `Color3Value` instance.
@external(javascript, "roblox:new", "Color3Value")
pub fn new() -> Instance(Color3Value)

/// Reads the `Value` property of `Color3Value`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(Color3Value)) -> Color3

/// Sets the `Value` property of `Color3Value`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(Color3Value), value value: Color3) -> Nil

/// Connects to the `Color3Value.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(Color3Value),
  notify: fn(Color3) -> Nil,
) -> Connection

/// Connects once to the `Color3Value.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(Color3Value),
  notify: fn(Color3) -> Nil,
) -> Connection

/// Yields until `Color3Value.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(Color3Value), yield: Yield) -> Color3
