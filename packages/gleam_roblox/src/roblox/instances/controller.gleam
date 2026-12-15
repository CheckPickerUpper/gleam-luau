import roblox/enums/button
import roblox/types.{
  type ClassToken, type Connection, type Controller, type Instance, type Unknown,
  type Yield,
}

/// Class token for narrowing values to `Controller`.
pub fn class() -> ClassToken(Instance(Controller(Unknown))) {
  types.class_token("Controller")
}

/// Calls `Controller:BindButton`.
@external(javascript, "roblox:method", "BindButton")
pub fn bind_button(
  self: Instance(Controller(sub)),
  button button: button.Button,
  caption caption: String,
) -> Nil

/// Calls `Controller:GetButton`.
@external(javascript, "roblox:method", "GetButton")
pub fn get_button(
  self: Instance(Controller(sub)),
  button button: button.Button,
) -> Bool

/// Calls `Controller:UnbindButton`.
@external(javascript, "roblox:method", "UnbindButton")
pub fn unbind_button(
  self: Instance(Controller(sub)),
  button button: button.Button,
) -> Nil

/// Connects to the `Controller.ButtonChanged` event.
@external(javascript, "roblox:event_connect", "ButtonChanged")
pub fn on_button_changed(
  self: Instance(Controller(sub)),
  notify: fn(button.Button) -> Nil,
) -> Connection

/// Connects once to the `Controller.ButtonChanged` event.
@external(javascript, "roblox:event_once", "ButtonChanged")
pub fn once_button_changed(
  self: Instance(Controller(sub)),
  notify: fn(button.Button) -> Nil,
) -> Connection

/// Yields until `Controller.ButtonChanged` fires.
@external(javascript, "roblox:event_wait", "ButtonChanged")
pub fn wait_button_changed(
  self: Instance(Controller(sub)),
  yield: Yield,
) -> button.Button
