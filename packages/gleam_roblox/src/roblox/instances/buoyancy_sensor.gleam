import roblox/types.{
  type BuoyancySensor, type ClassToken, type Instance, type SensorBase,
}

/// Class token for narrowing values to `BuoyancySensor`.
pub fn class() -> ClassToken(Instance(SensorBase(BuoyancySensor))) {
  types.class_token("BuoyancySensor")
}

/// Creates a new `BuoyancySensor` instance.
@external(javascript, "roblox:new", "BuoyancySensor")
pub fn new() -> Instance(SensorBase(BuoyancySensor))

/// Reads the `FullySubmerged` property of `BuoyancySensor`.
@external(javascript, "roblox:get", "FullySubmerged")
pub fn fully_submerged(self: Instance(SensorBase(BuoyancySensor))) -> Bool

/// Sets the `FullySubmerged` property of `BuoyancySensor`.
@external(javascript, "roblox:set", "FullySubmerged")
pub fn set_fully_submerged(
  self: Instance(SensorBase(BuoyancySensor)),
  value value: Bool,
) -> Nil

/// Reads the `TouchingSurface` property of `BuoyancySensor`.
@external(javascript, "roblox:get", "TouchingSurface")
pub fn touching_surface(self: Instance(SensorBase(BuoyancySensor))) -> Bool

/// Sets the `TouchingSurface` property of `BuoyancySensor`.
@external(javascript, "roblox:set", "TouchingSurface")
pub fn set_touching_surface(
  self: Instance(SensorBase(BuoyancySensor)),
  value value: Bool,
) -> Nil
