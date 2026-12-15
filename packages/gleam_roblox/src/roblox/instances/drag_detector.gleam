import gleam/option.{type Option}
import roblox/enums/drag_detector_drag_style
import roblox/enums/drag_detector_permission_policy
import roblox/enums/drag_detector_response_style
import roblox/enums/key_code
import roblox/types.{
  type BasePart, type CFrame, type ClassToken, type ClickDetector,
  type Connection, type Content, type ContentId, type DragDetector,
  type Instance, type LuauFunction, type OptionalCoordinateFrame,
  type PVInstance, type Player, type Ray, type Unknown, type Vector3, type Yield,
}

/// Class token for narrowing values to `DragDetector`.
pub fn class() -> ClassToken(Instance(ClickDetector(DragDetector))) {
  types.class_token("DragDetector")
}

/// Creates a new `DragDetector` instance.
@external(javascript, "roblox:new", "DragDetector")
pub fn new() -> Instance(ClickDetector(DragDetector))

/// Reads the `ActivatedCursorIcon` property of `DragDetector`.
@external(javascript, "roblox:get", "ActivatedCursorIcon")
pub fn activated_cursor_icon(
  self: Instance(ClickDetector(DragDetector)),
) -> ContentId

/// Sets the `ActivatedCursorIcon` property of `DragDetector`.
@external(javascript, "roblox:set", "ActivatedCursorIcon")
pub fn set_activated_cursor_icon(
  self: Instance(ClickDetector(DragDetector)),
  value value: ContentId,
) -> Nil

/// Reads the `ActivatedCursorIconContent` property of `DragDetector`.
@external(javascript, "roblox:get", "ActivatedCursorIconContent")
pub fn activated_cursor_icon_content(
  self: Instance(ClickDetector(DragDetector)),
) -> Content

/// Sets the `ActivatedCursorIconContent` property of `DragDetector`.
@external(javascript, "roblox:set", "ActivatedCursorIconContent")
pub fn set_activated_cursor_icon_content(
  self: Instance(ClickDetector(DragDetector)),
  value value: Content,
) -> Nil

/// Reads the `ApplyAtCenterOfMass` property of `DragDetector`.
@external(javascript, "roblox:get", "ApplyAtCenterOfMass")
pub fn apply_at_center_of_mass(
  self: Instance(ClickDetector(DragDetector)),
) -> Bool

/// Sets the `ApplyAtCenterOfMass` property of `DragDetector`.
@external(javascript, "roblox:set", "ApplyAtCenterOfMass")
pub fn set_apply_at_center_of_mass(
  self: Instance(ClickDetector(DragDetector)),
  value value: Bool,
) -> Nil

/// Reads the `Axis` property of `DragDetector`.
@external(javascript, "roblox:get", "Axis")
pub fn axis(self: Instance(ClickDetector(DragDetector))) -> Vector3

/// Sets the `Axis` property of `DragDetector`.
@external(javascript, "roblox:set", "Axis")
pub fn set_axis(
  self: Instance(ClickDetector(DragDetector)),
  value value: Vector3,
) -> Nil

/// Reads the `DragFrame` property of `DragDetector`.
@external(javascript, "roblox:get", "DragFrame")
pub fn drag_frame(self: Instance(ClickDetector(DragDetector))) -> CFrame

/// Sets the `DragFrame` property of `DragDetector`.
@external(javascript, "roblox:set", "DragFrame")
pub fn set_drag_frame(
  self: Instance(ClickDetector(DragDetector)),
  value value: CFrame,
) -> Nil

/// Reads the `DragStyle` property of `DragDetector`.
@external(javascript, "roblox:get", "DragStyle")
pub fn drag_style(
  self: Instance(ClickDetector(DragDetector)),
) -> drag_detector_drag_style.DragDetectorDragStyle

/// Sets the `DragStyle` property of `DragDetector`.
@external(javascript, "roblox:set", "DragStyle")
pub fn set_drag_style(
  self: Instance(ClickDetector(DragDetector)),
  value value: drag_detector_drag_style.DragDetectorDragStyle,
) -> Nil

/// Reads the `Enabled` property of `DragDetector`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ClickDetector(DragDetector))) -> Bool

/// Sets the `Enabled` property of `DragDetector`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(ClickDetector(DragDetector)),
  value value: Bool,
) -> Nil

/// Reads the `GamepadModeSwitchKeyCode` property of `DragDetector`.
@external(javascript, "roblox:get", "GamepadModeSwitchKeyCode")
pub fn gamepad_mode_switch_key_code(
  self: Instance(ClickDetector(DragDetector)),
) -> key_code.KeyCode

/// Sets the `GamepadModeSwitchKeyCode` property of `DragDetector`.
@external(javascript, "roblox:set", "GamepadModeSwitchKeyCode")
pub fn set_gamepad_mode_switch_key_code(
  self: Instance(ClickDetector(DragDetector)),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `KeyboardModeSwitchKeyCode` property of `DragDetector`.
@external(javascript, "roblox:get", "KeyboardModeSwitchKeyCode")
pub fn keyboard_mode_switch_key_code(
  self: Instance(ClickDetector(DragDetector)),
) -> key_code.KeyCode

/// Sets the `KeyboardModeSwitchKeyCode` property of `DragDetector`.
@external(javascript, "roblox:set", "KeyboardModeSwitchKeyCode")
pub fn set_keyboard_mode_switch_key_code(
  self: Instance(ClickDetector(DragDetector)),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `MaxDragAngle` property of `DragDetector`.
@external(javascript, "roblox:get", "MaxDragAngle")
pub fn max_drag_angle(self: Instance(ClickDetector(DragDetector))) -> Float

/// Sets the `MaxDragAngle` property of `DragDetector`.
@external(javascript, "roblox:set", "MaxDragAngle")
pub fn set_max_drag_angle(
  self: Instance(ClickDetector(DragDetector)),
  value value: Float,
) -> Nil

/// Reads the `MaxDragTranslation` property of `DragDetector`.
@external(javascript, "roblox:get", "MaxDragTranslation")
pub fn max_drag_translation(
  self: Instance(ClickDetector(DragDetector)),
) -> Vector3

/// Sets the `MaxDragTranslation` property of `DragDetector`.
@external(javascript, "roblox:set", "MaxDragTranslation")
pub fn set_max_drag_translation(
  self: Instance(ClickDetector(DragDetector)),
  value value: Vector3,
) -> Nil

/// Reads the `MaxForce` property of `DragDetector`.
@external(javascript, "roblox:get", "MaxForce")
pub fn max_force(self: Instance(ClickDetector(DragDetector))) -> Float

/// Sets the `MaxForce` property of `DragDetector`.
@external(javascript, "roblox:set", "MaxForce")
pub fn set_max_force(
  self: Instance(ClickDetector(DragDetector)),
  value value: Float,
) -> Nil

/// Reads the `MaxTorque` property of `DragDetector`.
@external(javascript, "roblox:get", "MaxTorque")
pub fn max_torque(self: Instance(ClickDetector(DragDetector))) -> Float

/// Sets the `MaxTorque` property of `DragDetector`.
@external(javascript, "roblox:set", "MaxTorque")
pub fn set_max_torque(
  self: Instance(ClickDetector(DragDetector)),
  value value: Float,
) -> Nil

/// Reads the `MinDragAngle` property of `DragDetector`.
@external(javascript, "roblox:get", "MinDragAngle")
pub fn min_drag_angle(self: Instance(ClickDetector(DragDetector))) -> Float

/// Sets the `MinDragAngle` property of `DragDetector`.
@external(javascript, "roblox:set", "MinDragAngle")
pub fn set_min_drag_angle(
  self: Instance(ClickDetector(DragDetector)),
  value value: Float,
) -> Nil

/// Reads the `MinDragTranslation` property of `DragDetector`.
@external(javascript, "roblox:get", "MinDragTranslation")
pub fn min_drag_translation(
  self: Instance(ClickDetector(DragDetector)),
) -> Vector3

/// Sets the `MinDragTranslation` property of `DragDetector`.
@external(javascript, "roblox:set", "MinDragTranslation")
pub fn set_min_drag_translation(
  self: Instance(ClickDetector(DragDetector)),
  value value: Vector3,
) -> Nil

/// Reads the `Orientation` property of `DragDetector`.
@external(javascript, "roblox:get", "Orientation")
pub fn orientation(self: Instance(ClickDetector(DragDetector))) -> Vector3

/// Sets the `Orientation` property of `DragDetector`.
@external(javascript, "roblox:set", "Orientation")
pub fn set_orientation(
  self: Instance(ClickDetector(DragDetector)),
  value value: Vector3,
) -> Nil

/// Reads the `PermissionPolicy` property of `DragDetector`.
@external(javascript, "roblox:get", "PermissionPolicy")
pub fn permission_policy(
  self: Instance(ClickDetector(DragDetector)),
) -> drag_detector_permission_policy.DragDetectorPermissionPolicy

/// Sets the `PermissionPolicy` property of `DragDetector`.
@external(javascript, "roblox:set", "PermissionPolicy")
pub fn set_permission_policy(
  self: Instance(ClickDetector(DragDetector)),
  value value: drag_detector_permission_policy.DragDetectorPermissionPolicy,
) -> Nil

/// Reads the `ReferenceInstance` property of `DragDetector`.
@external(javascript, "roblox:get_option", "ReferenceInstance")
pub fn reference_instance(
  self: Instance(ClickDetector(DragDetector)),
) -> Option(Instance(Unknown))

/// Sets the `ReferenceInstance` property of `DragDetector`.
@external(javascript, "roblox:set_option", "ReferenceInstance")
pub fn set_reference_instance(
  self: Instance(ClickDetector(DragDetector)),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `ResponseStyle` property of `DragDetector`.
@external(javascript, "roblox:get", "ResponseStyle")
pub fn response_style(
  self: Instance(ClickDetector(DragDetector)),
) -> drag_detector_response_style.DragDetectorResponseStyle

/// Sets the `ResponseStyle` property of `DragDetector`.
@external(javascript, "roblox:set", "ResponseStyle")
pub fn set_response_style(
  self: Instance(ClickDetector(DragDetector)),
  value value: drag_detector_response_style.DragDetectorResponseStyle,
) -> Nil

/// Reads the `Responsiveness` property of `DragDetector`.
@external(javascript, "roblox:get", "Responsiveness")
pub fn responsiveness(self: Instance(ClickDetector(DragDetector))) -> Float

/// Sets the `Responsiveness` property of `DragDetector`.
@external(javascript, "roblox:set", "Responsiveness")
pub fn set_responsiveness(
  self: Instance(ClickDetector(DragDetector)),
  value value: Float,
) -> Nil

/// Reads the `RunLocally` property of `DragDetector`.
@external(javascript, "roblox:get", "RunLocally")
pub fn run_locally(self: Instance(ClickDetector(DragDetector))) -> Bool

/// Sets the `RunLocally` property of `DragDetector`.
@external(javascript, "roblox:set", "RunLocally")
pub fn set_run_locally(
  self: Instance(ClickDetector(DragDetector)),
  value value: Bool,
) -> Nil

/// Reads the `SecondaryAxis` property of `DragDetector`.
@external(javascript, "roblox:get", "SecondaryAxis")
pub fn secondary_axis(self: Instance(ClickDetector(DragDetector))) -> Vector3

/// Sets the `SecondaryAxis` property of `DragDetector`.
@external(javascript, "roblox:set", "SecondaryAxis")
pub fn set_secondary_axis(
  self: Instance(ClickDetector(DragDetector)),
  value value: Vector3,
) -> Nil

/// Reads the `TrackballRadialPullFactor` property of `DragDetector`.
@external(javascript, "roblox:get", "TrackballRadialPullFactor")
pub fn trackball_radial_pull_factor(
  self: Instance(ClickDetector(DragDetector)),
) -> Float

/// Sets the `TrackballRadialPullFactor` property of `DragDetector`.
@external(javascript, "roblox:set", "TrackballRadialPullFactor")
pub fn set_trackball_radial_pull_factor(
  self: Instance(ClickDetector(DragDetector)),
  value value: Float,
) -> Nil

/// Reads the `TrackballRollFactor` property of `DragDetector`.
@external(javascript, "roblox:get", "TrackballRollFactor")
pub fn trackball_roll_factor(
  self: Instance(ClickDetector(DragDetector)),
) -> Float

/// Sets the `TrackballRollFactor` property of `DragDetector`.
@external(javascript, "roblox:set", "TrackballRollFactor")
pub fn set_trackball_roll_factor(
  self: Instance(ClickDetector(DragDetector)),
  value value: Float,
) -> Nil

/// Reads the `VRSwitchKeyCode` property of `DragDetector`.
@external(javascript, "roblox:get", "VRSwitchKeyCode")
pub fn vr_switch_key_code(
  self: Instance(ClickDetector(DragDetector)),
) -> key_code.KeyCode

/// Sets the `VRSwitchKeyCode` property of `DragDetector`.
@external(javascript, "roblox:set", "VRSwitchKeyCode")
pub fn set_vr_switch_key_code(
  self: Instance(ClickDetector(DragDetector)),
  value value: key_code.KeyCode,
) -> Nil

/// Reads the `WorldAxis` property of `DragDetector`.
@external(javascript, "roblox:get", "WorldAxis")
pub fn world_axis(self: Instance(ClickDetector(DragDetector))) -> Vector3

/// Sets the `WorldAxis` property of `DragDetector`.
@external(javascript, "roblox:set", "WorldAxis")
pub fn set_world_axis(
  self: Instance(ClickDetector(DragDetector)),
  value value: Vector3,
) -> Nil

/// Reads the `WorldSecondaryAxis` property of `DragDetector`.
@external(javascript, "roblox:get", "WorldSecondaryAxis")
pub fn world_secondary_axis(
  self: Instance(ClickDetector(DragDetector)),
) -> Vector3

/// Sets the `WorldSecondaryAxis` property of `DragDetector`.
@external(javascript, "roblox:set", "WorldSecondaryAxis")
pub fn set_world_secondary_axis(
  self: Instance(ClickDetector(DragDetector)),
  value value: Vector3,
) -> Nil

/// Calls `DragDetector:AddConstraintFunction`.
@external(javascript, "roblox:method", "AddConstraintFunction")
pub fn add_constraint_function(
  self: Instance(ClickDetector(DragDetector)),
  priority priority: Int,
  function function: LuauFunction,
) -> Connection

/// Calls `DragDetector:GetReferenceFrame`.
@external(javascript, "roblox:method", "GetReferenceFrame")
pub fn get_reference_frame(
  self: Instance(ClickDetector(DragDetector)),
) -> CFrame

/// Calls `DragDetector:RestartDrag`.
@external(javascript, "roblox:method", "RestartDrag")
pub fn restart_drag(self: Instance(ClickDetector(DragDetector))) -> Nil

/// Calls `DragDetector:SetDragStyleFunction`.
@external(javascript, "roblox:method", "SetDragStyleFunction")
pub fn set_drag_style_function(
  self: Instance(ClickDetector(DragDetector)),
  function function: LuauFunction,
) -> Nil

/// Calls `DragDetector:SetPermissionPolicyFunction`.
@external(javascript, "roblox:method", "SetPermissionPolicyFunction")
pub fn set_permission_policy_function(
  self: Instance(ClickDetector(DragDetector)),
  function function: LuauFunction,
) -> Nil

/// Connects to the `DragDetector.DragContinue` event.
@external(javascript, "roblox:event_connect", "DragContinue")
pub fn on_drag_continue(
  self: Instance(ClickDetector(DragDetector)),
  notify: fn(Instance(Player), Ray, CFrame, OptionalCoordinateFrame, Bool) ->
    Nil,
) -> Connection

/// Connects once to the `DragDetector.DragContinue` event.
@external(javascript, "roblox:event_once", "DragContinue")
pub fn once_drag_continue(
  self: Instance(ClickDetector(DragDetector)),
  notify: fn(Instance(Player), Ray, CFrame, OptionalCoordinateFrame, Bool) ->
    Nil,
) -> Connection

/// Yields until `DragDetector.DragContinue` fires.
@external(javascript, "roblox:event_wait_tuple", "DragContinue")
pub fn wait_drag_continue(
  self: Instance(ClickDetector(DragDetector)),
  yield: Yield,
) -> #(Instance(Player), Ray, CFrame, OptionalCoordinateFrame, Bool)

/// Connects to the `DragDetector.DragEnd` event.
@external(javascript, "roblox:event_connect", "DragEnd")
pub fn on_drag_end(
  self: Instance(ClickDetector(DragDetector)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `DragDetector.DragEnd` event.
@external(javascript, "roblox:event_once", "DragEnd")
pub fn once_drag_end(
  self: Instance(ClickDetector(DragDetector)),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `DragDetector.DragEnd` fires.
@external(javascript, "roblox:event_wait", "DragEnd")
pub fn wait_drag_end(
  self: Instance(ClickDetector(DragDetector)),
  yield: Yield,
) -> Instance(Player)

/// Connects to the `DragDetector.DragStart` event.
@external(javascript, "roblox:event_connect", "DragStart")
pub fn on_drag_start(
  self: Instance(ClickDetector(DragDetector)),
  notify: fn(
    Instance(Player),
    Ray,
    CFrame,
    CFrame,
    Instance(PVInstance(BasePart(Unknown))),
    OptionalCoordinateFrame,
    Bool,
  ) -> Nil,
) -> Connection

/// Connects once to the `DragDetector.DragStart` event.
@external(javascript, "roblox:event_once", "DragStart")
pub fn once_drag_start(
  self: Instance(ClickDetector(DragDetector)),
  notify: fn(
    Instance(Player),
    Ray,
    CFrame,
    CFrame,
    Instance(PVInstance(BasePart(Unknown))),
    OptionalCoordinateFrame,
    Bool,
  ) -> Nil,
) -> Connection

/// Yields until `DragDetector.DragStart` fires.
@external(javascript, "roblox:event_wait_tuple", "DragStart")
pub fn wait_drag_start(
  self: Instance(ClickDetector(DragDetector)),
  yield: Yield,
) -> #(
  Instance(Player),
  Ray,
  CFrame,
  CFrame,
  Instance(PVInstance(BasePart(Unknown))),
  OptionalCoordinateFrame,
  Bool,
)
