import roblox/types.{
  type ClassToken, type Controller, type Instance, type VehicleController,
}

/// Class token for narrowing values to `VehicleController`.
pub fn class() -> ClassToken(Instance(Controller(VehicleController))) {
  types.class_token("VehicleController")
}

/// Creates a new `VehicleController` instance.
@external(javascript, "roblox:new", "VehicleController")
pub fn new() -> Instance(Controller(VehicleController))
