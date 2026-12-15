import roblox/types.{
  type ClassToken, type Instance, type PhysicsActivitySensor, type SensorBase,
  type Vector3,
}

/// Class token for narrowing values to `PhysicsActivitySensor`.
pub fn class() -> ClassToken(Instance(SensorBase(PhysicsActivitySensor))) {
  types.class_token("PhysicsActivitySensor")
}

/// Creates a new `PhysicsActivitySensor` instance.
@external(javascript, "roblox:new", "PhysicsActivitySensor")
pub fn new() -> Instance(SensorBase(PhysicsActivitySensor))

/// Reads the `Active` property of `PhysicsActivitySensor`.
@external(javascript, "roblox:get", "Active")
pub fn active(self: Instance(SensorBase(PhysicsActivitySensor))) -> Bool

/// Reads the `Position` property of `PhysicsActivitySensor`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(SensorBase(PhysicsActivitySensor))) -> Vector3

/// Sets the `Position` property of `PhysicsActivitySensor`.
@external(javascript, "roblox:set", "Position")
pub fn set_position(
  self: Instance(SensorBase(PhysicsActivitySensor)),
  value value: Vector3,
) -> Nil

/// Reads the `Size` property of `PhysicsActivitySensor`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(SensorBase(PhysicsActivitySensor))) -> Vector3

/// Sets the `Size` property of `PhysicsActivitySensor`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(SensorBase(PhysicsActivitySensor)),
  value value: Vector3,
) -> Nil
