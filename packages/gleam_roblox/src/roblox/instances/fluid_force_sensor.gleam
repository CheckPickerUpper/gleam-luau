import roblox/types.{
  type CFrame, type ClassToken, type FluidForceSensor, type Instance,
  type SensorBase, type Variant, type Vector3, type Yield,
}

/// Class token for narrowing values to `FluidForceSensor`.
pub fn class() -> ClassToken(Instance(SensorBase(FluidForceSensor))) {
  types.class_token("FluidForceSensor")
}

/// Creates a new `FluidForceSensor` instance.
@external(javascript, "roblox:new", "FluidForceSensor")
pub fn new() -> Instance(SensorBase(FluidForceSensor))

/// Reads the `BuoyancyForce` property of `FluidForceSensor`.
@external(javascript, "roblox:get", "BuoyancyForce")
pub fn buoyancy_force(self: Instance(SensorBase(FluidForceSensor))) -> Vector3

/// Reads the `BuoyancyTorque` property of `FluidForceSensor`.
@external(javascript, "roblox:get", "BuoyancyTorque")
pub fn buoyancy_torque(self: Instance(SensorBase(FluidForceSensor))) -> Vector3

/// Reads the `CenterOfPressure` property of `FluidForceSensor`.
@external(javascript, "roblox:get", "CenterOfPressure")
pub fn center_of_pressure(
  self: Instance(SensorBase(FluidForceSensor)),
) -> Vector3

/// Reads the `Force` property of `FluidForceSensor`.
@external(javascript, "roblox:get", "Force")
pub fn force(self: Instance(SensorBase(FluidForceSensor))) -> Vector3

/// Reads the `Torque` property of `FluidForceSensor`.
@external(javascript, "roblox:get", "Torque")
pub fn torque(self: Instance(SensorBase(FluidForceSensor))) -> Vector3

/// Calls `FluidForceSensor:EvaluateAsync`.
@external(javascript, "roblox:yield_method", "EvaluateAsync")
pub fn evaluate_async(
  self: Instance(SensorBase(FluidForceSensor)),
  linear_velocity linear_velocity: Vector3,
  angular_velocity angular_velocity: Vector3,
  cframe cframe: CFrame,
  yield yield: Yield,
) -> Variant
