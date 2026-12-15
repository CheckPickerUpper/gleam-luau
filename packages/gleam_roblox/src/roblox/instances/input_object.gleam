import roblox/enums/key_code
import roblox/enums/modifier_key
import roblox/enums/user_input_state
import roblox/enums/user_input_type
import roblox/types.{
  type ClassToken, type InputObject, type Instance, type Vector3,
}

/// Class token for narrowing values to `InputObject`.
pub fn class() -> ClassToken(Instance(InputObject)) {
  types.class_token("InputObject")
}

/// Reads the `Delta` property of `InputObject`.
@external(javascript, "roblox:get", "Delta")
pub fn delta(self: Instance(InputObject)) -> Vector3

/// Sets the `Delta` property of `InputObject`.
@external(javascript, "roblox:set", "Delta")
pub fn set_delta(self: Instance(InputObject), value value: Vector3) -> Nil

/// Reads the `KeyCode` property of `InputObject`.
@external(javascript, "roblox:get", "KeyCode")
pub fn key_code(self: Instance(InputObject)) -> key_code.KeyCode

/// Sets the `KeyCode` property of `InputObject`.
@external(javascript, "roblox:set", "KeyCode")
pub fn set_key_code(
  self: Instance(InputObject),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `Position` property of `InputObject`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(InputObject)) -> Vector3

/// Sets the `Position` property of `InputObject`.
@external(javascript, "roblox:set", "Position")
pub fn set_position(self: Instance(InputObject), value value: Vector3) -> Nil

/// Reads the `UserInputState` property of `InputObject`.
@external(javascript, "roblox:get", "UserInputState")
pub fn user_input_state(
  self: Instance(InputObject),
) -> user_input_state.UserInputState

/// Sets the `UserInputState` property of `InputObject`.
@external(javascript, "roblox:set", "UserInputState")
pub fn set_user_input_state(
  self: Instance(InputObject),
  value value: user_input_state.UserInputState,
) -> Nil

/// Reads the `UserInputType` property of `InputObject`.
@external(javascript, "roblox:get", "UserInputType")
pub fn user_input_type(
  self: Instance(InputObject),
) -> user_input_type.UserInputType

/// Sets the `UserInputType` property of `InputObject`.
@external(javascript, "roblox:set", "UserInputType")
pub fn set_user_input_type(
  self: Instance(InputObject),
  value value: user_input_type.UserInputType,
) -> Nil

/// Calls `InputObject:IsModifierKeyDown`.
@external(javascript, "roblox:method", "IsModifierKeyDown")
pub fn is_modifier_key_down(
  self: Instance(InputObject),
  modifier_key modifier_key: modifier_key.ModifierKey,
) -> Bool
