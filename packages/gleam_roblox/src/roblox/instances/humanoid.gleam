import gleam/option.{type Option}
import roblox/enums/asset_type_verification
import roblox/enums/body_part_r15
import roblox/enums/humanoid_display_distance_type
import roblox/enums/humanoid_health_display_type
import roblox/enums/humanoid_rig_type
import roblox/enums/humanoid_state_type
import roblox/enums/limb
import roblox/enums/material
import roblox/enums/name_occlusion
import roblox/types.{
  type Array, type BasePart, type ClassToken, type Connection, type Humanoid,
  type HumanoidDescription, type Instance, type PVInstance, type Unknown,
  type Variant, type Vector3, type Yield,
}

/// Class token for narrowing values to `Humanoid`.
pub fn class() -> ClassToken(Instance(Humanoid)) {
  types.class_token("Humanoid")
}

/// Creates a new `Humanoid` instance.
@external(javascript, "roblox:new", "Humanoid")
pub fn new() -> Instance(Humanoid)

/// Reads the `AutoJumpEnabled` property of `Humanoid`.
@external(javascript, "roblox:get", "AutoJumpEnabled")
pub fn auto_jump_enabled(self: Instance(Humanoid)) -> Bool

/// Sets the `AutoJumpEnabled` property of `Humanoid`.
@external(javascript, "roblox:set", "AutoJumpEnabled")
pub fn set_auto_jump_enabled(self: Instance(Humanoid), value value: Bool) -> Nil

/// Reads the `AutoRotate` property of `Humanoid`.
@external(javascript, "roblox:get", "AutoRotate")
pub fn auto_rotate(self: Instance(Humanoid)) -> Bool

/// Sets the `AutoRotate` property of `Humanoid`.
@external(javascript, "roblox:set", "AutoRotate")
pub fn set_auto_rotate(self: Instance(Humanoid), value value: Bool) -> Nil

/// Reads the `AutomaticScalingEnabled` property of `Humanoid`.
@external(javascript, "roblox:get", "AutomaticScalingEnabled")
pub fn automatic_scaling_enabled(self: Instance(Humanoid)) -> Bool

/// Sets the `AutomaticScalingEnabled` property of `Humanoid`.
@external(javascript, "roblox:set", "AutomaticScalingEnabled")
pub fn set_automatic_scaling_enabled(
  self: Instance(Humanoid),
  value value: Bool,
) -> Nil

/// Reads the `BreakJointsOnDeath` property of `Humanoid`.
@external(javascript, "roblox:get", "BreakJointsOnDeath")
pub fn break_joints_on_death(self: Instance(Humanoid)) -> Bool

/// Sets the `BreakJointsOnDeath` property of `Humanoid`.
@external(javascript, "roblox:set", "BreakJointsOnDeath")
pub fn set_break_joints_on_death(
  self: Instance(Humanoid),
  value value: Bool,
) -> Nil

/// Reads the `CameraOffset` property of `Humanoid`.
@external(javascript, "roblox:get", "CameraOffset")
pub fn camera_offset(self: Instance(Humanoid)) -> Vector3

/// Sets the `CameraOffset` property of `Humanoid`.
@external(javascript, "roblox:set", "CameraOffset")
pub fn set_camera_offset(self: Instance(Humanoid), value value: Vector3) -> Nil

/// Reads the `DisplayDistanceType` property of `Humanoid`.
@external(javascript, "roblox:get", "DisplayDistanceType")
pub fn display_distance_type(
  self: Instance(Humanoid),
) -> humanoid_display_distance_type.HumanoidDisplayDistanceType

/// Sets the `DisplayDistanceType` property of `Humanoid`.
@external(javascript, "roblox:set", "DisplayDistanceType")
pub fn set_display_distance_type(
  self: Instance(Humanoid),
  value value: humanoid_display_distance_type.HumanoidDisplayDistanceType,
) -> Nil

/// Reads the `DisplayName` property of `Humanoid`.
@external(javascript, "roblox:get", "DisplayName")
pub fn display_name(self: Instance(Humanoid)) -> String

/// Sets the `DisplayName` property of `Humanoid`.
@external(javascript, "roblox:set", "DisplayName")
pub fn set_display_name(self: Instance(Humanoid), value value: String) -> Nil

/// Reads the `EvaluateStateMachine` property of `Humanoid`.
@external(javascript, "roblox:get", "EvaluateStateMachine")
pub fn evaluate_state_machine(self: Instance(Humanoid)) -> Bool

/// Sets the `EvaluateStateMachine` property of `Humanoid`.
@external(javascript, "roblox:set", "EvaluateStateMachine")
pub fn set_evaluate_state_machine(
  self: Instance(Humanoid),
  value value: Bool,
) -> Nil

/// Reads the `FloorMaterial` property of `Humanoid`.
@external(javascript, "roblox:get", "FloorMaterial")
pub fn floor_material(self: Instance(Humanoid)) -> material.Material

/// Reads the `Health` property of `Humanoid`.
@external(javascript, "roblox:get", "Health")
pub fn health(self: Instance(Humanoid)) -> Float

/// Sets the `Health` property of `Humanoid`.
@external(javascript, "roblox:set", "Health")
pub fn set_health(self: Instance(Humanoid), value value: Float) -> Nil

/// Reads the `HealthDisplayDistance` property of `Humanoid`.
@external(javascript, "roblox:get", "HealthDisplayDistance")
pub fn health_display_distance(self: Instance(Humanoid)) -> Float

/// Sets the `HealthDisplayDistance` property of `Humanoid`.
@external(javascript, "roblox:set", "HealthDisplayDistance")
pub fn set_health_display_distance(
  self: Instance(Humanoid),
  value value: Float,
) -> Nil

/// Reads the `HealthDisplayType` property of `Humanoid`.
@external(javascript, "roblox:get", "HealthDisplayType")
pub fn health_display_type(
  self: Instance(Humanoid),
) -> humanoid_health_display_type.HumanoidHealthDisplayType

/// Sets the `HealthDisplayType` property of `Humanoid`.
@external(javascript, "roblox:set", "HealthDisplayType")
pub fn set_health_display_type(
  self: Instance(Humanoid),
  value value: humanoid_health_display_type.HumanoidHealthDisplayType,
) -> Nil

/// Reads the `HipHeight` property of `Humanoid`.
@external(javascript, "roblox:get", "HipHeight")
pub fn hip_height(self: Instance(Humanoid)) -> Float

/// Sets the `HipHeight` property of `Humanoid`.
@external(javascript, "roblox:set", "HipHeight")
pub fn set_hip_height(self: Instance(Humanoid), value value: Float) -> Nil

/// Reads the `Jump` property of `Humanoid`.
@external(javascript, "roblox:get", "Jump")
pub fn jump(self: Instance(Humanoid)) -> Bool

/// Sets the `Jump` property of `Humanoid`.
@external(javascript, "roblox:set", "Jump")
pub fn set_jump(self: Instance(Humanoid), value value: Bool) -> Nil

/// Reads the `JumpHeight` property of `Humanoid`.
@external(javascript, "roblox:get", "JumpHeight")
pub fn jump_height(self: Instance(Humanoid)) -> Float

/// Sets the `JumpHeight` property of `Humanoid`.
@external(javascript, "roblox:set", "JumpHeight")
pub fn set_jump_height(self: Instance(Humanoid), value value: Float) -> Nil

/// Reads the `JumpPower` property of `Humanoid`.
@external(javascript, "roblox:get", "JumpPower")
pub fn jump_power(self: Instance(Humanoid)) -> Float

/// Sets the `JumpPower` property of `Humanoid`.
@external(javascript, "roblox:set", "JumpPower")
pub fn set_jump_power(self: Instance(Humanoid), value value: Float) -> Nil

/// Reads the `MaxHealth` property of `Humanoid`.
@external(javascript, "roblox:get", "MaxHealth")
pub fn max_health(self: Instance(Humanoid)) -> Float

/// Sets the `MaxHealth` property of `Humanoid`.
@external(javascript, "roblox:set", "MaxHealth")
pub fn set_max_health(self: Instance(Humanoid), value value: Float) -> Nil

/// Reads the `MaxSlopeAngle` property of `Humanoid`.
@external(javascript, "roblox:get", "MaxSlopeAngle")
pub fn max_slope_angle(self: Instance(Humanoid)) -> Float

/// Sets the `MaxSlopeAngle` property of `Humanoid`.
@external(javascript, "roblox:set", "MaxSlopeAngle")
pub fn set_max_slope_angle(self: Instance(Humanoid), value value: Float) -> Nil

/// Reads the `MoveDirection` property of `Humanoid`.
@external(javascript, "roblox:get", "MoveDirection")
pub fn move_direction(self: Instance(Humanoid)) -> Vector3

/// Reads the `NameDisplayDistance` property of `Humanoid`.
@external(javascript, "roblox:get", "NameDisplayDistance")
pub fn name_display_distance(self: Instance(Humanoid)) -> Float

/// Sets the `NameDisplayDistance` property of `Humanoid`.
@external(javascript, "roblox:set", "NameDisplayDistance")
pub fn set_name_display_distance(
  self: Instance(Humanoid),
  value value: Float,
) -> Nil

/// Reads the `NameOcclusion` property of `Humanoid`.
@external(javascript, "roblox:get", "NameOcclusion")
pub fn name_occlusion(self: Instance(Humanoid)) -> name_occlusion.NameOcclusion

/// Sets the `NameOcclusion` property of `Humanoid`.
@external(javascript, "roblox:set", "NameOcclusion")
pub fn set_name_occlusion(
  self: Instance(Humanoid),
  value value: name_occlusion.NameOcclusion,
) -> Nil

/// Reads the `PlatformStand` property of `Humanoid`.
@external(javascript, "roblox:get", "PlatformStand")
pub fn platform_stand(self: Instance(Humanoid)) -> Bool

/// Sets the `PlatformStand` property of `Humanoid`.
@external(javascript, "roblox:set", "PlatformStand")
pub fn set_platform_stand(self: Instance(Humanoid), value value: Bool) -> Nil

/// Reads the `RequiresNeck` property of `Humanoid`.
@external(javascript, "roblox:get", "RequiresNeck")
pub fn requires_neck(self: Instance(Humanoid)) -> Bool

/// Sets the `RequiresNeck` property of `Humanoid`.
@external(javascript, "roblox:set", "RequiresNeck")
pub fn set_requires_neck(self: Instance(Humanoid), value value: Bool) -> Nil

/// Reads the `RigType` property of `Humanoid`.
@external(javascript, "roblox:get", "RigType")
pub fn rig_type(self: Instance(Humanoid)) -> humanoid_rig_type.HumanoidRigType

/// Sets the `RigType` property of `Humanoid`.
@external(javascript, "roblox:set", "RigType")
pub fn set_rig_type(
  self: Instance(Humanoid),
  value value: humanoid_rig_type.HumanoidRigType,
) -> Nil

/// Reads the `RootPart` property of `Humanoid`.
@external(javascript, "roblox:get_option", "RootPart")
pub fn root_part(
  self: Instance(Humanoid),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Reads the `SeatPart` property of `Humanoid`.
@external(javascript, "roblox:get_option", "SeatPart")
pub fn seat_part(
  self: Instance(Humanoid),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Reads the `Sit` property of `Humanoid`.
@external(javascript, "roblox:get", "Sit")
pub fn sit(self: Instance(Humanoid)) -> Bool

/// Sets the `Sit` property of `Humanoid`.
@external(javascript, "roblox:set", "Sit")
pub fn set_sit(self: Instance(Humanoid), value value: Bool) -> Nil

/// Reads the `TargetPoint` property of `Humanoid`.
@external(javascript, "roblox:get", "TargetPoint")
pub fn target_point(self: Instance(Humanoid)) -> Vector3

/// Sets the `TargetPoint` property of `Humanoid`.
@external(javascript, "roblox:set", "TargetPoint")
pub fn set_target_point(self: Instance(Humanoid), value value: Vector3) -> Nil

/// Reads the `UseJumpPower` property of `Humanoid`.
@external(javascript, "roblox:get", "UseJumpPower")
pub fn use_jump_power(self: Instance(Humanoid)) -> Bool

/// Sets the `UseJumpPower` property of `Humanoid`.
@external(javascript, "roblox:set", "UseJumpPower")
pub fn set_use_jump_power(self: Instance(Humanoid), value value: Bool) -> Nil

/// Reads the `WalkSpeed` property of `Humanoid`.
@external(javascript, "roblox:get", "WalkSpeed")
pub fn walk_speed(self: Instance(Humanoid)) -> Float

/// Sets the `WalkSpeed` property of `Humanoid`.
@external(javascript, "roblox:set", "WalkSpeed")
pub fn set_walk_speed(self: Instance(Humanoid), value value: Float) -> Nil

/// Reads the `WalkToPart` property of `Humanoid`.
@external(javascript, "roblox:get_option", "WalkToPart")
pub fn walk_to_part(
  self: Instance(Humanoid),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `WalkToPart` property of `Humanoid`.
@external(javascript, "roblox:set_option", "WalkToPart")
pub fn set_walk_to_part(
  self: Instance(Humanoid),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

/// Reads the `WalkToPoint` property of `Humanoid`.
@external(javascript, "roblox:get", "WalkToPoint")
pub fn walk_to_point(self: Instance(Humanoid)) -> Vector3

/// Sets the `WalkToPoint` property of `Humanoid`.
@external(javascript, "roblox:set", "WalkToPoint")
pub fn set_walk_to_point(self: Instance(Humanoid), value value: Vector3) -> Nil

/// Calls `Humanoid:AddAccessory`.
@external(javascript, "roblox:method", "AddAccessory")
pub fn add_accessory(
  self: Instance(Humanoid),
  accessory accessory: Instance(sub_1),
) -> Nil

/// Calls `Humanoid:BuildRigFromAttachments`.
@external(javascript, "roblox:method", "BuildRigFromAttachments")
pub fn build_rig_from_attachments(self: Instance(Humanoid)) -> Nil

/// Calls `Humanoid:ChangeState`.
@external(javascript, "roblox:method", "ChangeState")
pub fn change_state(
  self: Instance(Humanoid),
  state state: humanoid_state_type.HumanoidStateType,
) -> Nil

/// Calls `Humanoid:EquipTool`.
@external(javascript, "roblox:method", "EquipTool")
pub fn equip_tool(self: Instance(Humanoid), tool tool: Instance(sub_1)) -> Nil

/// Calls `Humanoid:GetAccessories`.
@external(javascript, "roblox:method_array", "GetAccessories")
pub fn get_accessories(self: Instance(Humanoid)) -> Array(Variant)

/// Calls `Humanoid:GetAppliedDescription`.
@external(javascript, "roblox:method_option", "GetAppliedDescription")
pub fn get_applied_description(
  self: Instance(Humanoid),
) -> Option(Instance(HumanoidDescription))

/// Calls `Humanoid:GetBodyPartR15`.
@external(javascript, "roblox:method", "GetBodyPartR15")
pub fn get_body_part_r15(
  self: Instance(Humanoid),
  part part: Instance(sub_1),
) -> body_part_r15.BodyPartR15

/// Calls `Humanoid:GetCanCollideOnDeath`.
@external(javascript, "roblox:method", "GetCanCollideOnDeath")
pub fn get_can_collide_on_death(
  self: Instance(Humanoid),
  part part: Instance(PVInstance(BasePart(sub_1))),
  fallback fallback: Bool,
) -> Bool

/// Calls `Humanoid:GetLimb`.
@external(javascript, "roblox:method", "GetLimb")
pub fn get_limb(
  self: Instance(Humanoid),
  part part: Instance(sub_1),
) -> limb.Limb

/// Calls `Humanoid:GetMoveVelocity`.
@external(javascript, "roblox:method", "GetMoveVelocity")
pub fn get_move_velocity(self: Instance(Humanoid)) -> Vector3

/// Calls `Humanoid:GetRelativeVelocityAtFloor`.
@external(javascript, "roblox:method", "GetRelativeVelocityAtFloor")
pub fn get_relative_velocity_at_floor(self: Instance(Humanoid)) -> Vector3

/// Calls `Humanoid:GetState`.
@external(javascript, "roblox:method", "GetState")
pub fn get_state(
  self: Instance(Humanoid),
) -> humanoid_state_type.HumanoidStateType

/// Calls `Humanoid:GetStateEnabled`.
@external(javascript, "roblox:method", "GetStateEnabled")
pub fn get_state_enabled(
  self: Instance(Humanoid),
  state state: humanoid_state_type.HumanoidStateType,
) -> Bool

/// Calls `Humanoid:Move`.
@external(javascript, "roblox:method", "Move")
pub fn move(
  self: Instance(Humanoid),
  move_direction move_direction: Vector3,
  relative_to_camera relative_to_camera: Bool,
) -> Nil

/// Calls `Humanoid:MoveTo`.
@external(javascript, "roblox:method", "MoveTo")
pub fn move_to(
  self: Instance(Humanoid),
  location location: Vector3,
  part part: Option(Instance(sub_1)),
) -> Nil

/// Calls `Humanoid:RemoveAccessories`.
@external(javascript, "roblox:method", "RemoveAccessories")
pub fn remove_accessories(self: Instance(Humanoid)) -> Nil

/// Calls `Humanoid:ReplaceBodyPartR15`.
@external(javascript, "roblox:method", "ReplaceBodyPartR15")
pub fn replace_body_part_r15(
  self: Instance(Humanoid),
  body_part body_part: body_part_r15.BodyPartR15,
  part part: Instance(PVInstance(BasePart(sub_1))),
) -> Bool

/// Calls `Humanoid:SetStateEnabled`.
@external(javascript, "roblox:method", "SetStateEnabled")
pub fn set_state_enabled(
  self: Instance(Humanoid),
  state state: humanoid_state_type.HumanoidStateType,
  enabled enabled: Bool,
) -> Nil

/// Calls `Humanoid:TakeDamage`.
@external(javascript, "roblox:method", "TakeDamage")
pub fn take_damage(self: Instance(Humanoid), amount amount: Float) -> Nil

/// Calls `Humanoid:UnequipTools`.
@external(javascript, "roblox:method", "UnequipTools")
pub fn unequip_tools(self: Instance(Humanoid)) -> Nil

/// Calls `Humanoid:ApplyAvatarRulesAsync`.
@external(javascript, "roblox:yield_method", "ApplyAvatarRulesAsync")
pub fn apply_avatar_rules_async(
  self: Instance(Humanoid),
  avatar_rules avatar_rules: Variant,
  yield yield: Yield,
) -> Nil

/// Calls `Humanoid:ApplyDescriptionAsync`.
@external(javascript, "roblox:yield_method", "ApplyDescriptionAsync")
pub fn apply_description_async(
  self: Instance(Humanoid),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  asset_type_verification asset_type_verification: asset_type_verification.AssetTypeVerification,
  yield yield: Yield,
) -> Nil

/// Calls `Humanoid:ApplyDescriptionResetAsync`.
@external(javascript, "roblox:yield_method", "ApplyDescriptionResetAsync")
pub fn apply_description_reset_async(
  self: Instance(Humanoid),
  humanoid_description humanoid_description: Instance(HumanoidDescription),
  asset_type_verification asset_type_verification: asset_type_verification.AssetTypeVerification,
  yield yield: Yield,
) -> Nil

/// Calls `Humanoid:PlayEmoteAsync`.
@external(javascript, "roblox:yield_method", "PlayEmoteAsync")
pub fn play_emote_async(
  self: Instance(Humanoid),
  emote_name emote_name: String,
  yield yield: Yield,
) -> Bool

/// Connects to the `Humanoid.ApplyDescriptionFinished` event.
@external(javascript, "roblox:event_connect", "ApplyDescriptionFinished")
pub fn on_apply_description_finished(
  self: Instance(Humanoid),
  notify: fn(Instance(HumanoidDescription)) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.ApplyDescriptionFinished` event.
@external(javascript, "roblox:event_once", "ApplyDescriptionFinished")
pub fn once_apply_description_finished(
  self: Instance(Humanoid),
  notify: fn(Instance(HumanoidDescription)) -> Nil,
) -> Connection

/// Yields until `Humanoid.ApplyDescriptionFinished` fires.
@external(javascript, "roblox:event_wait", "ApplyDescriptionFinished")
pub fn wait_apply_description_finished(
  self: Instance(Humanoid),
  yield: Yield,
) -> Instance(HumanoidDescription)

/// Connects to the `Humanoid.Climbing` event.
@external(javascript, "roblox:event_connect", "Climbing")
pub fn on_climbing(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Climbing` event.
@external(javascript, "roblox:event_once", "Climbing")
pub fn once_climbing(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `Humanoid.Climbing` fires.
@external(javascript, "roblox:event_wait", "Climbing")
pub fn wait_climbing(self: Instance(Humanoid), yield: Yield) -> Float

/// Connects to the `Humanoid.Died` event.
@external(javascript, "roblox:event_connect", "Died")
pub fn on_died(self: Instance(Humanoid), notify: fn() -> Nil) -> Connection

/// Connects once to the `Humanoid.Died` event.
@external(javascript, "roblox:event_once", "Died")
pub fn once_died(self: Instance(Humanoid), notify: fn() -> Nil) -> Connection

/// Yields until `Humanoid.Died` fires.
@external(javascript, "roblox:event_wait", "Died")
pub fn wait_died(self: Instance(Humanoid), yield: Yield) -> Nil

/// Connects to the `Humanoid.FallingDown` event.
@external(javascript, "roblox:event_connect", "FallingDown")
pub fn on_falling_down(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.FallingDown` event.
@external(javascript, "roblox:event_once", "FallingDown")
pub fn once_falling_down(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.FallingDown` fires.
@external(javascript, "roblox:event_wait", "FallingDown")
pub fn wait_falling_down(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.FreeFalling` event.
@external(javascript, "roblox:event_connect", "FreeFalling")
pub fn on_free_falling(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.FreeFalling` event.
@external(javascript, "roblox:event_once", "FreeFalling")
pub fn once_free_falling(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.FreeFalling` fires.
@external(javascript, "roblox:event_wait", "FreeFalling")
pub fn wait_free_falling(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.GettingUp` event.
@external(javascript, "roblox:event_connect", "GettingUp")
pub fn on_getting_up(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.GettingUp` event.
@external(javascript, "roblox:event_once", "GettingUp")
pub fn once_getting_up(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.GettingUp` fires.
@external(javascript, "roblox:event_wait", "GettingUp")
pub fn wait_getting_up(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.HealthChanged` event.
@external(javascript, "roblox:event_connect", "HealthChanged")
pub fn on_health_changed(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.HealthChanged` event.
@external(javascript, "roblox:event_once", "HealthChanged")
pub fn once_health_changed(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `Humanoid.HealthChanged` fires.
@external(javascript, "roblox:event_wait", "HealthChanged")
pub fn wait_health_changed(self: Instance(Humanoid), yield: Yield) -> Float

/// Connects to the `Humanoid.Jumping` event.
@external(javascript, "roblox:event_connect", "Jumping")
pub fn on_jumping(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Jumping` event.
@external(javascript, "roblox:event_once", "Jumping")
pub fn once_jumping(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.Jumping` fires.
@external(javascript, "roblox:event_wait", "Jumping")
pub fn wait_jumping(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.MoveToFinished` event.
@external(javascript, "roblox:event_connect", "MoveToFinished")
pub fn on_move_to_finished(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.MoveToFinished` event.
@external(javascript, "roblox:event_once", "MoveToFinished")
pub fn once_move_to_finished(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.MoveToFinished` fires.
@external(javascript, "roblox:event_wait", "MoveToFinished")
pub fn wait_move_to_finished(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.PlatformStanding` event.
@external(javascript, "roblox:event_connect", "PlatformStanding")
pub fn on_platform_standing(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.PlatformStanding` event.
@external(javascript, "roblox:event_once", "PlatformStanding")
pub fn once_platform_standing(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.PlatformStanding` fires.
@external(javascript, "roblox:event_wait", "PlatformStanding")
pub fn wait_platform_standing(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.Ragdoll` event.
@external(javascript, "roblox:event_connect", "Ragdoll")
pub fn on_ragdoll(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Ragdoll` event.
@external(javascript, "roblox:event_once", "Ragdoll")
pub fn once_ragdoll(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.Ragdoll` fires.
@external(javascript, "roblox:event_wait", "Ragdoll")
pub fn wait_ragdoll(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.Running` event.
@external(javascript, "roblox:event_connect", "Running")
pub fn on_running(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Running` event.
@external(javascript, "roblox:event_once", "Running")
pub fn once_running(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `Humanoid.Running` fires.
@external(javascript, "roblox:event_wait", "Running")
pub fn wait_running(self: Instance(Humanoid), yield: Yield) -> Float

/// Connects to the `Humanoid.Seated` event.
@external(javascript, "roblox:event_connect", "Seated")
pub fn on_seated(
  self: Instance(Humanoid),
  notify: fn(Bool, Option(Instance(PVInstance(BasePart(Unknown))))) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Seated` event.
@external(javascript, "roblox:event_once", "Seated")
pub fn once_seated(
  self: Instance(Humanoid),
  notify: fn(Bool, Option(Instance(PVInstance(BasePart(Unknown))))) -> Nil,
) -> Connection

/// Yields until `Humanoid.Seated` fires.
@external(javascript, "roblox:event_wait_tuple", "Seated")
pub fn wait_seated(
  self: Instance(Humanoid),
  yield: Yield,
) -> #(Bool, Option(Instance(PVInstance(BasePart(Unknown)))))

/// Connects to the `Humanoid.StateChanged` event.
@external(javascript, "roblox:event_connect", "StateChanged")
pub fn on_state_changed(
  self: Instance(Humanoid),
  notify: fn(
    humanoid_state_type.HumanoidStateType,
    humanoid_state_type.HumanoidStateType,
  ) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.StateChanged` event.
@external(javascript, "roblox:event_once", "StateChanged")
pub fn once_state_changed(
  self: Instance(Humanoid),
  notify: fn(
    humanoid_state_type.HumanoidStateType,
    humanoid_state_type.HumanoidStateType,
  ) -> Nil,
) -> Connection

/// Yields until `Humanoid.StateChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "StateChanged")
pub fn wait_state_changed(
  self: Instance(Humanoid),
  yield: Yield,
) -> #(
  humanoid_state_type.HumanoidStateType,
  humanoid_state_type.HumanoidStateType,
)

/// Connects to the `Humanoid.StateEnabledChanged` event.
@external(javascript, "roblox:event_connect", "StateEnabledChanged")
pub fn on_state_enabled_changed(
  self: Instance(Humanoid),
  notify: fn(humanoid_state_type.HumanoidStateType, Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.StateEnabledChanged` event.
@external(javascript, "roblox:event_once", "StateEnabledChanged")
pub fn once_state_enabled_changed(
  self: Instance(Humanoid),
  notify: fn(humanoid_state_type.HumanoidStateType, Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.StateEnabledChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "StateEnabledChanged")
pub fn wait_state_enabled_changed(
  self: Instance(Humanoid),
  yield: Yield,
) -> #(humanoid_state_type.HumanoidStateType, Bool)

/// Connects to the `Humanoid.Strafing` event.
@external(javascript, "roblox:event_connect", "Strafing")
pub fn on_strafing(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Strafing` event.
@external(javascript, "roblox:event_once", "Strafing")
pub fn once_strafing(
  self: Instance(Humanoid),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `Humanoid.Strafing` fires.
@external(javascript, "roblox:event_wait", "Strafing")
pub fn wait_strafing(self: Instance(Humanoid), yield: Yield) -> Bool

/// Connects to the `Humanoid.Swimming` event.
@external(javascript, "roblox:event_connect", "Swimming")
pub fn on_swimming(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Swimming` event.
@external(javascript, "roblox:event_once", "Swimming")
pub fn once_swimming(
  self: Instance(Humanoid),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `Humanoid.Swimming` fires.
@external(javascript, "roblox:event_wait", "Swimming")
pub fn wait_swimming(self: Instance(Humanoid), yield: Yield) -> Float

/// Connects to the `Humanoid.Touched` event.
@external(javascript, "roblox:event_connect", "Touched")
pub fn on_touched(
  self: Instance(Humanoid),
  notify: fn(
    Instance(PVInstance(BasePart(Unknown))),
    Instance(PVInstance(BasePart(Unknown))),
  ) -> Nil,
) -> Connection

/// Connects once to the `Humanoid.Touched` event.
@external(javascript, "roblox:event_once", "Touched")
pub fn once_touched(
  self: Instance(Humanoid),
  notify: fn(
    Instance(PVInstance(BasePart(Unknown))),
    Instance(PVInstance(BasePart(Unknown))),
  ) -> Nil,
) -> Connection

/// Yields until `Humanoid.Touched` fires.
@external(javascript, "roblox:event_wait_tuple", "Touched")
pub fn wait_touched(
  self: Instance(Humanoid),
  yield: Yield,
) -> #(
  Instance(PVInstance(BasePart(Unknown))),
  Instance(PVInstance(BasePart(Unknown))),
)
