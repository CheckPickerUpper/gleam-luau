import roblox/types.{
  type ClassToken, type ClimbController, type ControllerBase, type Instance,
}

/// Class token for narrowing values to `ClimbController`.
pub fn class() -> ClassToken(Instance(ControllerBase(ClimbController))) {
  types.class_token("ClimbController")
}

/// Creates a new `ClimbController` instance.
@external(javascript, "roblox:new", "ClimbController")
pub fn new() -> Instance(ControllerBase(ClimbController))

/// Reads the `AccelerationTime` property of `ClimbController`.
@external(javascript, "roblox:get", "AccelerationTime")
pub fn acceleration_time(
  self: Instance(ControllerBase(ClimbController)),
) -> Float

/// Sets the `AccelerationTime` property of `ClimbController`.
@external(javascript, "roblox:set", "AccelerationTime")
pub fn set_acceleration_time(
  self: Instance(ControllerBase(ClimbController)),
  value value: Float,
) -> Nil

/// Reads the `BalanceMaxTorque` property of `ClimbController`.
@external(javascript, "roblox:get", "BalanceMaxTorque")
pub fn balance_max_torque(
  self: Instance(ControllerBase(ClimbController)),
) -> Float

/// Sets the `BalanceMaxTorque` property of `ClimbController`.
@external(javascript, "roblox:set", "BalanceMaxTorque")
pub fn set_balance_max_torque(
  self: Instance(ControllerBase(ClimbController)),
  value value: Float,
) -> Nil

/// Reads the `BalanceSpeed` property of `ClimbController`.
@external(javascript, "roblox:get", "BalanceSpeed")
pub fn balance_speed(self: Instance(ControllerBase(ClimbController))) -> Float

/// Sets the `BalanceSpeed` property of `ClimbController`.
@external(javascript, "roblox:set", "BalanceSpeed")
pub fn set_balance_speed(
  self: Instance(ControllerBase(ClimbController)),
  value value: Float,
) -> Nil

/// Reads the `MoveMaxForce` property of `ClimbController`.
@external(javascript, "roblox:get", "MoveMaxForce")
pub fn move_max_force(self: Instance(ControllerBase(ClimbController))) -> Float

/// Sets the `MoveMaxForce` property of `ClimbController`.
@external(javascript, "roblox:set", "MoveMaxForce")
pub fn set_move_max_force(
  self: Instance(ControllerBase(ClimbController)),
  value value: Float,
) -> Nil
