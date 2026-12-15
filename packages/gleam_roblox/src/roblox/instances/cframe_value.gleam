import roblox/types.{
  type CFrame, type CFrameValue, type ClassToken, type Connection, type Instance,
  type Yield,
}

/// Class token for narrowing values to `CFrameValue`.
pub fn class() -> ClassToken(Instance(CFrameValue)) {
  types.class_token("CFrameValue")
}

/// Creates a new `CFrameValue` instance.
@external(javascript, "roblox:new", "CFrameValue")
pub fn new() -> Instance(CFrameValue)

/// Reads the `Value` property of `CFrameValue`.
@external(javascript, "roblox:get", "Value")
pub fn value(self: Instance(CFrameValue)) -> CFrame

/// Sets the `Value` property of `CFrameValue`.
@external(javascript, "roblox:set", "Value")
pub fn set_value(self: Instance(CFrameValue), value value: CFrame) -> Nil

/// Connects to the `CFrameValue.Changed` event.
@external(javascript, "roblox:event_connect", "Changed")
pub fn on_changed(
  self: Instance(CFrameValue),
  notify: fn(CFrame) -> Nil,
) -> Connection

/// Connects once to the `CFrameValue.Changed` event.
@external(javascript, "roblox:event_once", "Changed")
pub fn once_changed(
  self: Instance(CFrameValue),
  notify: fn(CFrame) -> Nil,
) -> Connection

/// Yields until `CFrameValue.Changed` fires.
@external(javascript, "roblox:event_wait", "Changed")
pub fn wait_changed(self: Instance(CFrameValue), yield: Yield) -> CFrame
