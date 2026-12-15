import roblox/types.{
  type AtmosphereSensor, type ClassToken, type Instance, type SensorBase,
  type Vector3,
}

/// Class token for narrowing values to `AtmosphereSensor`.
pub fn class() -> ClassToken(Instance(SensorBase(AtmosphereSensor))) {
  types.class_token("AtmosphereSensor")
}

/// Creates a new `AtmosphereSensor` instance.
@external(javascript, "roblox:new", "AtmosphereSensor")
pub fn new() -> Instance(SensorBase(AtmosphereSensor))

/// Reads the `AirDensity` property of `AtmosphereSensor`.
@external(javascript, "roblox:get", "AirDensity")
pub fn air_density(self: Instance(SensorBase(AtmosphereSensor))) -> Float

/// Reads the `RelativeWindVelocity` property of `AtmosphereSensor`.
@external(javascript, "roblox:get", "RelativeWindVelocity")
pub fn relative_wind_velocity(
  self: Instance(SensorBase(AtmosphereSensor)),
) -> Vector3
