import roblox/types.{
  type AirController, type ClassToken, type ControllerBase, type Instance,
}

/// Class token for narrowing values to `AirController`.
pub fn class() -> ClassToken(Instance(ControllerBase(AirController))) {
  types.class_token("AirController")
}

/// Creates a new `AirController` instance.
@external(javascript, "roblox:new", "AirController")
pub fn new() -> Instance(ControllerBase(AirController))

/// Reads the `BalanceMaxTorque` property of `AirController`.
@external(javascript, "roblox:get", "BalanceMaxTorque")
pub fn balance_max_torque(
  self: Instance(ControllerBase(AirController)),
) -> Float

/// Sets the `BalanceMaxTorque` property of `AirController`.
@external(javascript, "roblox:set", "BalanceMaxTorque")
pub fn set_balance_max_torque(
  self: Instance(ControllerBase(AirController)),
  value value: Float,
) -> Nil

/// Reads the `BalanceSpeed` property of `AirController`.
@external(javascript, "roblox:get", "BalanceSpeed")
pub fn balance_speed(self: Instance(ControllerBase(AirController))) -> Float

/// Sets the `BalanceSpeed` property of `AirController`.
@external(javascript, "roblox:set", "BalanceSpeed")
pub fn set_balance_speed(
  self: Instance(ControllerBase(AirController)),
  value value: Float,
) -> Nil

/// Reads the `MaintainAngularMomentum` property of `AirController`.
@external(javascript, "roblox:get", "MaintainAngularMomentum")
pub fn maintain_angular_momentum(
  self: Instance(ControllerBase(AirController)),
) -> Bool

/// Sets the `MaintainAngularMomentum` property of `AirController`.
@external(javascript, "roblox:set", "MaintainAngularMomentum")
pub fn set_maintain_angular_momentum(
  self: Instance(ControllerBase(AirController)),
  value value: Bool,
) -> Nil

/// Reads the `MaintainLinearMomentum` property of `AirController`.
@external(javascript, "roblox:get", "MaintainLinearMomentum")
pub fn maintain_linear_momentum(
  self: Instance(ControllerBase(AirController)),
) -> Bool

/// Sets the `MaintainLinearMomentum` property of `AirController`.
@external(javascript, "roblox:set", "MaintainLinearMomentum")
pub fn set_maintain_linear_momentum(
  self: Instance(ControllerBase(AirController)),
  value value: Bool,
) -> Nil

/// Reads the `MoveMaxForce` property of `AirController`.
@external(javascript, "roblox:get", "MoveMaxForce")
pub fn move_max_force(self: Instance(ControllerBase(AirController))) -> Float

/// Sets the `MoveMaxForce` property of `AirController`.
@external(javascript, "roblox:set", "MoveMaxForce")
pub fn set_move_max_force(
  self: Instance(ControllerBase(AirController)),
  value value: Float,
) -> Nil

/// Reads the `TurnMaxTorque` property of `AirController`.
@external(javascript, "roblox:get", "TurnMaxTorque")
pub fn turn_max_torque(self: Instance(ControllerBase(AirController))) -> Float

/// Sets the `TurnMaxTorque` property of `AirController`.
@external(javascript, "roblox:set", "TurnMaxTorque")
pub fn set_turn_max_torque(
  self: Instance(ControllerBase(AirController)),
  value value: Float,
) -> Nil

/// Reads the `TurnSpeedFactor` property of `AirController`.
@external(javascript, "roblox:get", "TurnSpeedFactor")
pub fn turn_speed_factor(self: Instance(ControllerBase(AirController))) -> Float

/// Sets the `TurnSpeedFactor` property of `AirController`.
@external(javascript, "roblox:set", "TurnSpeedFactor")
pub fn set_turn_speed_factor(
  self: Instance(ControllerBase(AirController)),
  value value: Float,
) -> Nil
