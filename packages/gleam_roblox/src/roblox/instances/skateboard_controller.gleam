import roblox/types.{
  type ClassToken, type Connection, type Controller, type Instance,
  type SkateboardController, type Yield,
}

/// Class token for narrowing values to `SkateboardController`.
pub fn class() -> ClassToken(Instance(Controller(SkateboardController))) {
  types.class_token("SkateboardController")
}

/// Creates a new `SkateboardController` instance.
@external(javascript, "roblox:new", "SkateboardController")
pub fn new() -> Instance(Controller(SkateboardController))

/// Reads the `Steer` property of `SkateboardController`.
@external(javascript, "roblox:get", "Steer")
pub fn steer(self: Instance(Controller(SkateboardController))) -> Float

/// Reads the `Throttle` property of `SkateboardController`.
@external(javascript, "roblox:get", "Throttle")
pub fn throttle(self: Instance(Controller(SkateboardController))) -> Float

/// Connects to the `SkateboardController.AxisChanged` event.
@external(javascript, "roblox:event_connect", "AxisChanged")
pub fn on_axis_changed(
  self: Instance(Controller(SkateboardController)),
  notify: fn(String) -> Nil,
) -> Connection

/// Connects once to the `SkateboardController.AxisChanged` event.
@external(javascript, "roblox:event_once", "AxisChanged")
pub fn once_axis_changed(
  self: Instance(Controller(SkateboardController)),
  notify: fn(String) -> Nil,
) -> Connection

/// Yields until `SkateboardController.AxisChanged` fires.
@external(javascript, "roblox:event_wait", "AxisChanged")
pub fn wait_axis_changed(
  self: Instance(Controller(SkateboardController)),
  yield: Yield,
) -> String
