import roblox/types.{
  type ClassToken, type ControllerBase, type GroundController, type Instance,
}

/// Class token for narrowing values to `GroundController`.
pub fn class() -> ClassToken(Instance(ControllerBase(GroundController))) {
  types.class_token("GroundController")
}

/// Creates a new `GroundController` instance.
@external(javascript, "roblox:new", "GroundController")
pub fn new() -> Instance(ControllerBase(GroundController))

/// Reads the `AccelerationLean` property of `GroundController`.
@external(javascript, "roblox:get", "AccelerationLean")
pub fn acceleration_lean(
  self: Instance(ControllerBase(GroundController)),
) -> Float

/// Sets the `AccelerationLean` property of `GroundController`.
@external(javascript, "roblox:set", "AccelerationLean")
pub fn set_acceleration_lean(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `AccelerationTime` property of `GroundController`.
@external(javascript, "roblox:get", "AccelerationTime")
pub fn acceleration_time(
  self: Instance(ControllerBase(GroundController)),
) -> Float

/// Sets the `AccelerationTime` property of `GroundController`.
@external(javascript, "roblox:set", "AccelerationTime")
pub fn set_acceleration_time(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `BalanceMaxTorque` property of `GroundController`.
@external(javascript, "roblox:get", "BalanceMaxTorque")
pub fn balance_max_torque(
  self: Instance(ControllerBase(GroundController)),
) -> Float

/// Sets the `BalanceMaxTorque` property of `GroundController`.
@external(javascript, "roblox:set", "BalanceMaxTorque")
pub fn set_balance_max_torque(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `BalanceSpeed` property of `GroundController`.
@external(javascript, "roblox:get", "BalanceSpeed")
pub fn balance_speed(self: Instance(ControllerBase(GroundController))) -> Float

/// Sets the `BalanceSpeed` property of `GroundController`.
@external(javascript, "roblox:set", "BalanceSpeed")
pub fn set_balance_speed(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `DecelerationTime` property of `GroundController`.
@external(javascript, "roblox:get", "DecelerationTime")
pub fn deceleration_time(
  self: Instance(ControllerBase(GroundController)),
) -> Float

/// Sets the `DecelerationTime` property of `GroundController`.
@external(javascript, "roblox:set", "DecelerationTime")
pub fn set_deceleration_time(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `Friction` property of `GroundController`.
@external(javascript, "roblox:get", "Friction")
pub fn friction(self: Instance(ControllerBase(GroundController))) -> Float

/// Sets the `Friction` property of `GroundController`.
@external(javascript, "roblox:set", "Friction")
pub fn set_friction(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `FrictionWeight` property of `GroundController`.
@external(javascript, "roblox:get", "FrictionWeight")
pub fn friction_weight(
  self: Instance(ControllerBase(GroundController)),
) -> Float

/// Sets the `FrictionWeight` property of `GroundController`.
@external(javascript, "roblox:set", "FrictionWeight")
pub fn set_friction_weight(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `GroundOffset` property of `GroundController`.
@external(javascript, "roblox:get", "GroundOffset")
pub fn ground_offset(self: Instance(ControllerBase(GroundController))) -> Float

/// Sets the `GroundOffset` property of `GroundController`.
@external(javascript, "roblox:set", "GroundOffset")
pub fn set_ground_offset(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `StandForce` property of `GroundController`.
@external(javascript, "roblox:get", "StandForce")
pub fn stand_force(self: Instance(ControllerBase(GroundController))) -> Float

/// Sets the `StandForce` property of `GroundController`.
@external(javascript, "roblox:set", "StandForce")
pub fn set_stand_force(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `StandSpeed` property of `GroundController`.
@external(javascript, "roblox:get", "StandSpeed")
pub fn stand_speed(self: Instance(ControllerBase(GroundController))) -> Float

/// Sets the `StandSpeed` property of `GroundController`.
@external(javascript, "roblox:set", "StandSpeed")
pub fn set_stand_speed(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil

/// Reads the `TurnSpeedFactor` property of `GroundController`.
@external(javascript, "roblox:get", "TurnSpeedFactor")
pub fn turn_speed_factor(
  self: Instance(ControllerBase(GroundController)),
) -> Float

/// Sets the `TurnSpeedFactor` property of `GroundController`.
@external(javascript, "roblox:set", "TurnSpeedFactor")
pub fn set_turn_speed_factor(
  self: Instance(ControllerBase(GroundController)),
  value value: Float,
) -> Nil
