import gleam/option.{type Option}
import roblox/types.{
  type BasePart, type ClassToken, type ControllerBase, type ControllerManager,
  type ControllerSensor, type Instance, type PVInstance, type SensorBase,
  type Unknown, type Vector3,
}

/// Class token for narrowing values to `ControllerManager`.
pub fn class() -> ClassToken(Instance(ControllerManager)) {
  types.class_token("ControllerManager")
}

/// Creates a new `ControllerManager` instance.
@external(javascript, "roblox:new", "ControllerManager")
pub fn new() -> Instance(ControllerManager)

/// Reads the `ActiveController` property of `ControllerManager`.
@external(javascript, "roblox:get_option", "ActiveController")
pub fn active_controller(
  self: Instance(ControllerManager),
) -> Option(Instance(ControllerBase(Unknown)))

/// Sets the `ActiveController` property of `ControllerManager`.
@external(javascript, "roblox:set_option", "ActiveController")
pub fn set_active_controller(
  self: Instance(ControllerManager),
  value value: Option(Instance(ControllerBase(sub_1))),
) -> Nil

/// Reads the `BaseMoveSpeed` property of `ControllerManager`.
@external(javascript, "roblox:get", "BaseMoveSpeed")
pub fn base_move_speed(self: Instance(ControllerManager)) -> Float

/// Sets the `BaseMoveSpeed` property of `ControllerManager`.
@external(javascript, "roblox:set", "BaseMoveSpeed")
pub fn set_base_move_speed(
  self: Instance(ControllerManager),
  value value: Float,
) -> Nil

/// Reads the `BaseTurnSpeed` property of `ControllerManager`.
@external(javascript, "roblox:get", "BaseTurnSpeed")
pub fn base_turn_speed(self: Instance(ControllerManager)) -> Float

/// Sets the `BaseTurnSpeed` property of `ControllerManager`.
@external(javascript, "roblox:set", "BaseTurnSpeed")
pub fn set_base_turn_speed(
  self: Instance(ControllerManager),
  value value: Float,
) -> Nil

/// Reads the `ClimbSensor` property of `ControllerManager`.
@external(javascript, "roblox:get_option", "ClimbSensor")
pub fn climb_sensor(
  self: Instance(ControllerManager),
) -> Option(Instance(SensorBase(ControllerSensor(Unknown))))

/// Sets the `ClimbSensor` property of `ControllerManager`.
@external(javascript, "roblox:set_option", "ClimbSensor")
pub fn set_climb_sensor(
  self: Instance(ControllerManager),
  value value: Option(Instance(SensorBase(ControllerSensor(sub_1)))),
) -> Nil

/// Reads the `FacingDirection` property of `ControllerManager`.
@external(javascript, "roblox:get", "FacingDirection")
pub fn facing_direction(self: Instance(ControllerManager)) -> Vector3

/// Sets the `FacingDirection` property of `ControllerManager`.
@external(javascript, "roblox:set", "FacingDirection")
pub fn set_facing_direction(
  self: Instance(ControllerManager),
  value value: Vector3,
) -> Nil

/// Reads the `GroundSensor` property of `ControllerManager`.
@external(javascript, "roblox:get_option", "GroundSensor")
pub fn ground_sensor(
  self: Instance(ControllerManager),
) -> Option(Instance(SensorBase(ControllerSensor(Unknown))))

/// Sets the `GroundSensor` property of `ControllerManager`.
@external(javascript, "roblox:set_option", "GroundSensor")
pub fn set_ground_sensor(
  self: Instance(ControllerManager),
  value value: Option(Instance(SensorBase(ControllerSensor(sub_1)))),
) -> Nil

/// Reads the `MovingDirection` property of `ControllerManager`.
@external(javascript, "roblox:get", "MovingDirection")
pub fn moving_direction(self: Instance(ControllerManager)) -> Vector3

/// Sets the `MovingDirection` property of `ControllerManager`.
@external(javascript, "roblox:set", "MovingDirection")
pub fn set_moving_direction(
  self: Instance(ControllerManager),
  value value: Vector3,
) -> Nil

/// Reads the `RootPart` property of `ControllerManager`.
@external(javascript, "roblox:get_option", "RootPart")
pub fn root_part(
  self: Instance(ControllerManager),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `RootPart` property of `ControllerManager`.
@external(javascript, "roblox:set_option", "RootPart")
pub fn set_root_part(
  self: Instance(ControllerManager),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

/// Reads the `UpDirection` property of `ControllerManager`.
@external(javascript, "roblox:get", "UpDirection")
pub fn up_direction(self: Instance(ControllerManager)) -> Vector3

/// Sets the `UpDirection` property of `ControllerManager`.
@external(javascript, "roblox:set", "UpDirection")
pub fn set_up_direction(
  self: Instance(ControllerManager),
  value value: Vector3,
) -> Nil
