import roblox/types.{
  type ClassToken, type ControllerBase, type Instance, type Unknown,
}

/// Class token for narrowing values to `ControllerBase`.
pub fn class() -> ClassToken(Instance(ControllerBase(Unknown))) {
  types.class_token("ControllerBase")
}

/// Reads the `Active` property of `ControllerBase`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(ControllerBase(sub))) -> Bool

/// Reads the `BalanceRigidityEnabled` property of `ControllerBase`.
@external(javascript, "roblox:get", "BalanceRigidityEnabled")
pub fn balance_rigidity_enabled(self: Instance(ControllerBase(sub))) -> Bool

/// Sets the `BalanceRigidityEnabled` property of `ControllerBase`.
@external(javascript, "roblox:set", "BalanceRigidityEnabled")
pub fn set_balance_rigidity_enabled(
  self: Instance(ControllerBase(sub)),
  value value: Bool,
) -> Nil

/// Reads the `MoveSpeedFactor` property of `ControllerBase`.
@external(javascript, "roblox:get", "MoveSpeedFactor")
pub fn move_speed_factor(self: Instance(ControllerBase(sub))) -> Float

/// Sets the `MoveSpeedFactor` property of `ControllerBase`.
@external(javascript, "roblox:set", "MoveSpeedFactor")
pub fn set_move_speed_factor(
  self: Instance(ControllerBase(sub)),
  value value: Float,
) -> Nil
