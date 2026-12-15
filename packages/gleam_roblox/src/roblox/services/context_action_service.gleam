import gleam/option.{type Option}
import roblox/enums/key_code
import roblox/enums/user_input_type
import roblox/types.{
  type ClassToken, type Connection, type ContextActionService, type Instance,
  type LuauFunction, type UDim2, type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `ContextActionService`.
pub fn class() -> ClassToken(Instance(ContextActionService)) {
  types.class_token("ContextActionService")
}

/// Returns the `ContextActionService` singleton service.
@external(javascript, "roblox:service", "ContextActionService")
pub fn service() -> Instance(ContextActionService)

/// Calls `ContextActionService:BindAction`.
@external(javascript, "roblox:method", "BindAction")
pub fn bind_action(
  self: Instance(ContextActionService),
  action_name action_name: String,
  function_to_bind function_to_bind: LuauFunction,
  create_touch_button create_touch_button: Bool,
  input_types input_types: Variant,
) -> Nil

/// Calls `ContextActionService:BindActionAtPriority`.
@external(javascript, "roblox:method", "BindActionAtPriority")
pub fn bind_action_at_priority(
  self: Instance(ContextActionService),
  action_name action_name: String,
  function_to_bind function_to_bind: LuauFunction,
  create_touch_button create_touch_button: Bool,
  priority_level priority_level: Int,
  input_types input_types: Variant,
) -> Nil

/// Calls `ContextActionService:BindActivate`.
@external(javascript, "roblox:method", "BindActivate")
pub fn bind_activate(
  self: Instance(ContextActionService),
  user_input_type_for_activation user_input_type_for_activation: user_input_type.UserInputType,
  key_codes_for_activation key_codes_for_activation: Variant,
) -> Nil

/// Calls `ContextActionService:GetAllBoundActionInfo`.
@external(javascript, "roblox:method", "GetAllBoundActionInfo")
pub fn get_all_bound_action_info(
  self: Instance(ContextActionService),
) -> Variant

/// Calls `ContextActionService:GetBoundActionInfo`.
@external(javascript, "roblox:method", "GetBoundActionInfo")
pub fn get_bound_action_info(
  self: Instance(ContextActionService),
  action_name action_name: String,
) -> Variant

/// Calls `ContextActionService:GetCurrentLocalToolIcon`.
@external(javascript, "roblox:method", "GetCurrentLocalToolIcon")
pub fn get_current_local_tool_icon(
  self: Instance(ContextActionService),
) -> String

/// Calls `ContextActionService:SetDescription`.
@external(javascript, "roblox:method", "SetDescription")
pub fn set_description(
  self: Instance(ContextActionService),
  action_name action_name: String,
  description description: String,
) -> Nil

/// Calls `ContextActionService:SetImage`.
@external(javascript, "roblox:method", "SetImage")
pub fn set_image(
  self: Instance(ContextActionService),
  action_name action_name: String,
  image image: String,
) -> Nil

/// Calls `ContextActionService:SetPosition`.
@external(javascript, "roblox:method", "SetPosition")
pub fn set_position(
  self: Instance(ContextActionService),
  action_name action_name: String,
  position position: UDim2,
) -> Nil

/// Calls `ContextActionService:SetTitle`.
@external(javascript, "roblox:method", "SetTitle")
pub fn set_title(
  self: Instance(ContextActionService),
  action_name action_name: String,
  title title: String,
) -> Nil

/// Calls `ContextActionService:UnbindAction`.
@external(javascript, "roblox:method", "UnbindAction")
pub fn unbind_action(
  self: Instance(ContextActionService),
  action_name action_name: String,
) -> Nil

/// Calls `ContextActionService:UnbindActivate`.
@external(javascript, "roblox:method", "UnbindActivate")
pub fn unbind_activate(
  self: Instance(ContextActionService),
  user_input_type_for_activation user_input_type_for_activation: user_input_type.UserInputType,
  key_code_for_activation key_code_for_activation: key_code.KeyCode,
) -> Nil

/// Calls `ContextActionService:UnbindAllActions`.
@external(javascript, "roblox:method", "UnbindAllActions")
pub fn unbind_all_actions(self: Instance(ContextActionService)) -> Nil

/// Calls `ContextActionService:GetButton`.
@external(javascript, "roblox:yield_method_option", "GetButton")
pub fn get_button(
  self: Instance(ContextActionService),
  action_name action_name: String,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Connects to the `ContextActionService.LocalToolEquipped` event.
@external(javascript, "roblox:event_connect", "LocalToolEquipped")
pub fn on_local_tool_equipped(
  self: Instance(ContextActionService),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ContextActionService.LocalToolEquipped` event.
@external(javascript, "roblox:event_once", "LocalToolEquipped")
pub fn once_local_tool_equipped(
  self: Instance(ContextActionService),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ContextActionService.LocalToolEquipped` fires.
@external(javascript, "roblox:event_wait", "LocalToolEquipped")
pub fn wait_local_tool_equipped(
  self: Instance(ContextActionService),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `ContextActionService.LocalToolUnequipped` event.
@external(javascript, "roblox:event_connect", "LocalToolUnequipped")
pub fn on_local_tool_unequipped(
  self: Instance(ContextActionService),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ContextActionService.LocalToolUnequipped` event.
@external(javascript, "roblox:event_once", "LocalToolUnequipped")
pub fn once_local_tool_unequipped(
  self: Instance(ContextActionService),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ContextActionService.LocalToolUnequipped` fires.
@external(javascript, "roblox:event_wait", "LocalToolUnequipped")
pub fn wait_local_tool_unequipped(
  self: Instance(ContextActionService),
  yield: Yield,
) -> Instance(Unknown)
