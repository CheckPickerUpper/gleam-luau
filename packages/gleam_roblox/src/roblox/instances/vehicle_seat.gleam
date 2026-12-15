import gleam/option.{type Option}
import roblox/types.{
  type BasePart, type ClassToken, type Humanoid, type Instance, type PVInstance,
  type VehicleSeat,
}

/// Class token for narrowing values to `VehicleSeat`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(VehicleSeat)))) {
  types.class_token("VehicleSeat")
}

/// Creates a new `VehicleSeat` instance.
@external(javascript, "roblox:new", "VehicleSeat")
pub fn new() -> Instance(PVInstance(BasePart(VehicleSeat)))

/// Reads the `AreHingesDetected` property of `VehicleSeat`.
@external(javascript, "roblox:get", "AreHingesDetected")
pub fn are_hinges_detected(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
) -> Int

/// Reads the `Disabled` property of `VehicleSeat`.
@external(javascript, "roblox:get", "Disabled")
pub fn disabled(self: Instance(PVInstance(BasePart(VehicleSeat)))) -> Bool

/// Sets the `Disabled` property of `VehicleSeat`.
@external(javascript, "roblox:set", "Disabled")
pub fn set_disabled(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Bool,
) -> Nil

/// Reads the `HeadsUpDisplay` property of `VehicleSeat`.
@external(javascript, "roblox:get", "HeadsUpDisplay")
pub fn heads_up_display(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
) -> Bool

/// Sets the `HeadsUpDisplay` property of `VehicleSeat`.
@external(javascript, "roblox:set", "HeadsUpDisplay")
pub fn set_heads_up_display(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Bool,
) -> Nil

/// Reads the `MaxSpeed` property of `VehicleSeat`.
@external(javascript, "roblox:get", "MaxSpeed")
pub fn max_speed(self: Instance(PVInstance(BasePart(VehicleSeat)))) -> Float

/// Sets the `MaxSpeed` property of `VehicleSeat`.
@external(javascript, "roblox:set", "MaxSpeed")
pub fn set_max_speed(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Float,
) -> Nil

/// Reads the `Occupant` property of `VehicleSeat`.
@external(javascript, "roblox:get_option", "Occupant")
pub fn occupant(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
) -> Option(Instance(Humanoid))

/// Reads the `Steer` property of `VehicleSeat`.
@external(javascript, "roblox:get", "Steer")
pub fn steer(self: Instance(PVInstance(BasePart(VehicleSeat)))) -> Int

/// Sets the `Steer` property of `VehicleSeat`.
@external(javascript, "roblox:set", "Steer")
pub fn set_steer(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Int,
) -> Nil

/// Reads the `SteerFloat` property of `VehicleSeat`.
@external(javascript, "roblox:get", "SteerFloat")
pub fn steer_float(self: Instance(PVInstance(BasePart(VehicleSeat)))) -> Float

/// Sets the `SteerFloat` property of `VehicleSeat`.
@external(javascript, "roblox:set", "SteerFloat")
pub fn set_steer_float(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Float,
) -> Nil

/// Reads the `Throttle` property of `VehicleSeat`.
@external(javascript, "roblox:get", "Throttle")
pub fn throttle(self: Instance(PVInstance(BasePart(VehicleSeat)))) -> Int

/// Sets the `Throttle` property of `VehicleSeat`.
@external(javascript, "roblox:set", "Throttle")
pub fn set_throttle(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Int,
) -> Nil

/// Reads the `ThrottleFloat` property of `VehicleSeat`.
@external(javascript, "roblox:get", "ThrottleFloat")
pub fn throttle_float(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
) -> Float

/// Sets the `ThrottleFloat` property of `VehicleSeat`.
@external(javascript, "roblox:set", "ThrottleFloat")
pub fn set_throttle_float(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Float,
) -> Nil

/// Reads the `Torque` property of `VehicleSeat`.
@external(javascript, "roblox:get", "Torque")
pub fn torque(self: Instance(PVInstance(BasePart(VehicleSeat)))) -> Float

/// Sets the `Torque` property of `VehicleSeat`.
@external(javascript, "roblox:set", "Torque")
pub fn set_torque(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Float,
) -> Nil

/// Reads the `TurnSpeed` property of `VehicleSeat`.
@external(javascript, "roblox:get", "TurnSpeed")
pub fn turn_speed(self: Instance(PVInstance(BasePart(VehicleSeat)))) -> Float

/// Sets the `TurnSpeed` property of `VehicleSeat`.
@external(javascript, "roblox:set", "TurnSpeed")
pub fn set_turn_speed(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  value value: Float,
) -> Nil

/// Calls `VehicleSeat:Sit`.
@external(javascript, "roblox:method", "Sit")
pub fn sit(
  self: Instance(PVInstance(BasePart(VehicleSeat))),
  humanoid humanoid: Instance(sub_1),
) -> Nil
