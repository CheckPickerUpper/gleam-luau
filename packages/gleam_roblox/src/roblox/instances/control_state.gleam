import gleam/option.{type Option}
import roblox/enums/state_reference_frame
import roblox/types.{
  type CFrame, type ClassToken, type Connection, type ControlState,
  type Instance, type Player, type Variant, type Vector2, type Vector3,
  type Yield,
}

/// Class token for narrowing values to `ControlState`.
pub fn class() -> ClassToken(Instance(ControlState)) {
  types.class_token("ControlState")
}

/// Creates a new `ControlState` instance.
@external(javascript, "roblox:new", "ControlState")
pub fn new() -> Instance(ControlState)

/// Reads the `Owner` property of `ControlState`.
@external(javascript, "roblox:get_option", "Owner")
pub fn owner(self: Instance(ControlState)) -> Option(Instance(Player))

/// Sets the `Owner` property of `ControlState`.
@external(javascript, "roblox:set_option", "Owner")
pub fn set_owner(
  self: Instance(ControlState),
  value value: Option(Instance(Player)),
) -> Nil

/// Calls `ControlState:AddBoolField`.
@external(javascript, "roblox:method", "AddBoolField")
pub fn add_bool_field(
  self: Instance(ControlState),
  name name: String,
  default_value default_value: Bool,
) -> Nil

/// Calls `ControlState:AddCFrameField`.
@external(javascript, "roblox:method", "AddCFrameField")
pub fn add_cframe_field(
  self: Instance(ControlState),
  name name: String,
  default_value default_value: CFrame,
) -> Nil

/// Calls `ControlState:AddInstanceField`.
@external(javascript, "roblox:method", "AddInstanceField")
pub fn add_instance_field(
  self: Instance(ControlState),
  name name: String,
) -> Nil

/// Calls `ControlState:AddIntField`.
@external(javascript, "roblox:method", "AddIntField")
pub fn add_int_field(
  self: Instance(ControlState),
  name name: String,
  default_value default_value: Float,
  min min: Float,
  max max: Float,
) -> Nil

/// Calls `ControlState:AddNumberField`.
@external(javascript, "roblox:method", "AddNumberField")
pub fn add_number_field(
  self: Instance(ControlState),
  name name: String,
  default_value default_value: Float,
  min min: Float,
  max max: Float,
) -> Nil

/// Calls `ControlState:AddUnitVector3Field`.
@external(javascript, "roblox:method", "AddUnitVector3Field")
pub fn add_unit_vector3_field(
  self: Instance(ControlState),
  name name: String,
  default_value default_value: Vector3,
) -> Nil

/// Calls `ControlState:AddVector2Field`.
@external(javascript, "roblox:method", "AddVector2Field")
pub fn add_vector2_field(
  self: Instance(ControlState),
  name name: String,
  default_value default_value: Vector2,
  max_magnitude max_magnitude: Float,
) -> Nil

/// Calls `ControlState:AddVector3Field`.
@external(javascript, "roblox:method", "AddVector3Field")
pub fn add_vector3_field(
  self: Instance(ControlState),
  name name: String,
  default_value default_value: Vector3,
  max_magnitude max_magnitude: Float,
) -> Nil

/// Calls `ControlState:GetChangedState`.
@external(javascript, "roblox:method", "GetChangedState")
pub fn get_changed_state(
  self: Instance(ControlState),
  prev prev: state_reference_frame.StateReferenceFrame,
  next next: state_reference_frame.StateReferenceFrame,
) -> Variant

/// Calls `ControlState:GetReplicationWeight`.
@external(javascript, "roblox:method", "GetReplicationWeight")
pub fn get_replication_weight(self: Instance(ControlState)) -> Float

/// Calls `ControlState:GetState`.
@external(javascript, "roblox:method", "GetState")
pub fn get_state(
  self: Instance(ControlState),
  ref ref: state_reference_frame.StateReferenceFrame,
) -> Variant

/// Calls `ControlState:HasField`.
@external(javascript, "roblox:method", "HasField")
pub fn has_field(self: Instance(ControlState), name name: String) -> Bool

/// Calls `ControlState:SetField`.
@external(javascript, "roblox:method", "SetField")
pub fn set_field(
  self: Instance(ControlState),
  name name: String,
  value value: Variant,
) -> Nil

/// Calls `ControlState:UpdateFields`.
@external(javascript, "roblox:method", "UpdateFields")
pub fn update_fields(self: Instance(ControlState), state state: Variant) -> Nil

/// Connects to the `ControlState.OnStateChanged` event.
@external(javascript, "roblox:event_connect", "OnStateChanged")
pub fn on_on_state_changed(
  self: Instance(ControlState),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `ControlState.OnStateChanged` event.
@external(javascript, "roblox:event_once", "OnStateChanged")
pub fn once_on_state_changed(
  self: Instance(ControlState),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `ControlState.OnStateChanged` fires.
@external(javascript, "roblox:event_wait", "OnStateChanged")
pub fn wait_on_state_changed(self: Instance(ControlState), yield: Yield) -> Nil
