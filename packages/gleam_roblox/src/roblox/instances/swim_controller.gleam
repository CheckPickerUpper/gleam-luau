import roblox/types.{
  type ClassToken, type ControllerBase, type Instance, type SwimController,
}

/// Class token for narrowing values to `SwimController`.
pub fn class() -> ClassToken(Instance(ControllerBase(SwimController))) {
  types.class_token("SwimController")
}

/// Creates a new `SwimController` instance.
@external(javascript, "roblox:new", "SwimController")
pub fn new() -> Instance(ControllerBase(SwimController))

/// Reads the `AccelerationTime` property of `SwimController`.
@external(javascript, "roblox:get", "AccelerationTime")
pub fn acceleration_time(
  self: Instance(ControllerBase(SwimController)),
) -> Float

/// Sets the `AccelerationTime` property of `SwimController`.
@external(javascript, "roblox:set", "AccelerationTime")
pub fn set_acceleration_time(
  self: Instance(ControllerBase(SwimController)),
  value value: Float,
) -> Nil

/// Reads the `PitchMaxTorque` property of `SwimController`.
@external(javascript, "roblox:get", "PitchMaxTorque")
pub fn pitch_max_torque(self: Instance(ControllerBase(SwimController))) -> Float

/// Sets the `PitchMaxTorque` property of `SwimController`.
@external(javascript, "roblox:set", "PitchMaxTorque")
pub fn set_pitch_max_torque(
  self: Instance(ControllerBase(SwimController)),
  value value: Float,
) -> Nil

/// Reads the `PitchSpeedFactor` property of `SwimController`.
@external(javascript, "roblox:get", "PitchSpeedFactor")
pub fn pitch_speed_factor(
  self: Instance(ControllerBase(SwimController)),
) -> Float

/// Sets the `PitchSpeedFactor` property of `SwimController`.
@external(javascript, "roblox:set", "PitchSpeedFactor")
pub fn set_pitch_speed_factor(
  self: Instance(ControllerBase(SwimController)),
  value value: Float,
) -> Nil

/// Reads the `RollMaxTorque` property of `SwimController`.
@external(javascript, "roblox:get", "RollMaxTorque")
pub fn roll_max_torque(self: Instance(ControllerBase(SwimController))) -> Float

/// Sets the `RollMaxTorque` property of `SwimController`.
@external(javascript, "roblox:set", "RollMaxTorque")
pub fn set_roll_max_torque(
  self: Instance(ControllerBase(SwimController)),
  value value: Float,
) -> Nil

/// Reads the `RollSpeedFactor` property of `SwimController`.
@external(javascript, "roblox:get", "RollSpeedFactor")
pub fn roll_speed_factor(
  self: Instance(ControllerBase(SwimController)),
) -> Float

/// Sets the `RollSpeedFactor` property of `SwimController`.
@external(javascript, "roblox:set", "RollSpeedFactor")
pub fn set_roll_speed_factor(
  self: Instance(ControllerBase(SwimController)),
  value value: Float,
) -> Nil
