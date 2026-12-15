import roblox/types.{
  type ClassToken, type Instance, type StudioDeviceSimulatorService,
  type Variant, type Yield,
}

/// Class token for narrowing values to `StudioDeviceSimulatorService`.
pub fn class() -> ClassToken(Instance(StudioDeviceSimulatorService)) {
  types.class_token("StudioDeviceSimulatorService")
}

/// Returns the `StudioDeviceSimulatorService` singleton service.
@external(javascript, "roblox:service", "StudioDeviceSimulatorService")
pub fn service() -> Instance(StudioDeviceSimulatorService)

/// Calls `StudioDeviceSimulatorService:GetSimulatorStateAsync`.
@external(javascript, "roblox:yield_method", "GetSimulatorStateAsync")
pub fn get_simulator_state_async(
  self: Instance(StudioDeviceSimulatorService),
  simulator_name simulator_name: String,
  yield yield: Yield,
) -> Variant

/// Calls `StudioDeviceSimulatorService:SetSimulatorControlAsync`.
@external(javascript, "roblox:yield_method", "SetSimulatorControlAsync")
pub fn set_simulator_control_async(
  self: Instance(StudioDeviceSimulatorService),
  simulator_name simulator_name: String,
  control_id control_id: String,
  value value: Variant,
  yield yield: Yield,
) -> Nil
