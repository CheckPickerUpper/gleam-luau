import roblox/enums/sensor_update_type
import roblox/types.{
  type ClassToken, type Connection, type Instance, type SensorBase, type Unknown,
  type Yield,
}

/// Class token for narrowing values to `SensorBase`.
pub fn class() -> ClassToken(Instance(SensorBase(Unknown))) {
  types.class_token("SensorBase")
}

/// Reads the `UpdateType` property of `SensorBase`.
@external(javascript, "roblox:get", "UpdateType")
pub fn update_type(
  self: Instance(SensorBase(sub)),
) -> sensor_update_type.SensorUpdateType

/// Sets the `UpdateType` property of `SensorBase`.
@external(javascript, "roblox:set", "UpdateType")
pub fn set_update_type(
  self: Instance(SensorBase(sub)),
  value value: sensor_update_type.SensorUpdateType,
) -> Nil

/// Connects to the `SensorBase.OnSensorOutputChanged` event.
@external(javascript, "roblox:event_connect", "OnSensorOutputChanged")
pub fn on_on_sensor_output_changed(
  self: Instance(SensorBase(sub)),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `SensorBase.OnSensorOutputChanged` event.
@external(javascript, "roblox:event_once", "OnSensorOutputChanged")
pub fn once_on_sensor_output_changed(
  self: Instance(SensorBase(sub)),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `SensorBase.OnSensorOutputChanged` fires.
@external(javascript, "roblox:event_wait", "OnSensorOutputChanged")
pub fn wait_on_sensor_output_changed(
  self: Instance(SensorBase(sub)),
  yield: Yield,
) -> Nil
