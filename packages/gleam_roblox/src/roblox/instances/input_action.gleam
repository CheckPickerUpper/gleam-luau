import gleam/option.{type Option}
import roblox/enums/input_action_type
import roblox/types.{
  type ClassToken, type Connection, type InputAction, type InputBinding,
  type Instance, type Variant, type Yield,
}

/// Class token for narrowing values to `InputAction`.
pub fn class() -> ClassToken(Instance(InputAction)) {
  types.class_token("InputAction")
}

/// Creates a new `InputAction` instance.
@external(javascript, "roblox:new", "InputAction")
pub fn new() -> Instance(InputAction)

/// Reads the `DisplayName` property of `InputAction`.
@external(javascript, "roblox:get", "DisplayName")
pub fn display_name(self: Instance(InputAction)) -> String

/// Sets the `DisplayName` property of `InputAction`.
@external(javascript, "roblox:set", "DisplayName")
pub fn set_display_name(self: Instance(InputAction), value value: String) -> Nil

/// Reads the `Enabled` property of `InputAction`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(InputAction)) -> Bool

/// Sets the `Enabled` property of `InputAction`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(InputAction), value value: Bool) -> Nil

/// Reads the `PreferredBinding` property of `InputAction`.
@external(javascript, "roblox:get_option", "PreferredBinding")
pub fn preferred_binding(
  self: Instance(InputAction),
) -> Option(Instance(InputBinding))

/// Reads the `Type` property of `InputAction`.
@external(javascript, "roblox:get", "Type")
pub fn type_(self: Instance(InputAction)) -> input_action_type.InputActionType

/// Sets the `Type` property of `InputAction`.
@external(javascript, "roblox:set", "Type")
pub fn set_type(
  self: Instance(InputAction),
  value value: input_action_type.InputActionType,
) -> Nil

/// Calls `InputAction:GetState`.
@external(javascript, "roblox:method", "GetState")
pub fn get_state(self: Instance(InputAction)) -> Variant

/// Connects to the `InputAction.Pressed` event.
@external(javascript, "roblox:event_connect", "Pressed")
pub fn on_pressed(
  self: Instance(InputAction),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `InputAction.Pressed` event.
@external(javascript, "roblox:event_once", "Pressed")
pub fn once_pressed(
  self: Instance(InputAction),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `InputAction.Pressed` fires.
@external(javascript, "roblox:event_wait", "Pressed")
pub fn wait_pressed(self: Instance(InputAction), yield: Yield) -> Nil

/// Connects to the `InputAction.Released` event.
@external(javascript, "roblox:event_connect", "Released")
pub fn on_released(
  self: Instance(InputAction),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `InputAction.Released` event.
@external(javascript, "roblox:event_once", "Released")
pub fn once_released(
  self: Instance(InputAction),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `InputAction.Released` fires.
@external(javascript, "roblox:event_wait", "Released")
pub fn wait_released(self: Instance(InputAction), yield: Yield) -> Nil

/// Connects to the `InputAction.StateChanged` event.
@external(javascript, "roblox:event_connect", "StateChanged")
pub fn on_state_changed(
  self: Instance(InputAction),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `InputAction.StateChanged` event.
@external(javascript, "roblox:event_once", "StateChanged")
pub fn once_state_changed(
  self: Instance(InputAction),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `InputAction.StateChanged` fires.
@external(javascript, "roblox:event_wait", "StateChanged")
pub fn wait_state_changed(self: Instance(InputAction), yield: Yield) -> Variant
