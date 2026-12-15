import gleam/option.{type Option}
import roblox/enums/material
import roblox/enums/sensor_mode
import roblox/types.{
  type BasePart, type CFrame, type ClassToken, type ControllerPartSensor,
  type ControllerSensor, type Instance, type PVInstance, type SensorBase,
  type Unknown, type Vector3,
}

/// Class token for narrowing values to `ControllerPartSensor`.
pub fn class() -> ClassToken(
  Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) {
  types.class_token("ControllerPartSensor")
}

/// Creates a new `ControllerPartSensor` instance.
@external(javascript, "roblox:new", "ControllerPartSensor")
pub fn new() -> Instance(SensorBase(ControllerSensor(ControllerPartSensor)))

/// Reads the `HitFrame` property of `ControllerPartSensor`.
@external(javascript, "roblox:get", "HitFrame")
pub fn hit_frame(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> CFrame

/// Sets the `HitFrame` property of `ControllerPartSensor`.
@external(javascript, "roblox:set", "HitFrame")
pub fn set_hit_frame(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: CFrame,
) -> Nil

/// Reads the `HitNormal` property of `ControllerPartSensor`.
@external(javascript, "roblox:get", "HitNormal")
pub fn hit_normal(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> Vector3

/// Sets the `HitNormal` property of `ControllerPartSensor`.
@external(javascript, "roblox:set", "HitNormal")
pub fn set_hit_normal(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: Vector3,
) -> Nil

/// Reads the `LadderSearchHeight` property of `ControllerPartSensor`.
@external(javascript, "roblox:get", "LadderSearchHeight")
pub fn ladder_search_height(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> Float

/// Sets the `LadderSearchHeight` property of `ControllerPartSensor`.
@external(javascript, "roblox:set", "LadderSearchHeight")
pub fn set_ladder_search_height(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: Float,
) -> Nil

/// Reads the `LadderSearchOffset` property of `ControllerPartSensor`.
@external(javascript, "roblox:get", "LadderSearchOffset")
pub fn ladder_search_offset(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> Float

/// Sets the `LadderSearchOffset` property of `ControllerPartSensor`.
@external(javascript, "roblox:set", "LadderSearchOffset")
pub fn set_ladder_search_offset(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: Float,
) -> Nil

/// Reads the `SearchDistance` property of `ControllerPartSensor`.
@external(javascript, "roblox:get", "SearchDistance")
pub fn search_distance(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> Float

/// Sets the `SearchDistance` property of `ControllerPartSensor`.
@external(javascript, "roblox:set", "SearchDistance")
pub fn set_search_distance(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: Float,
) -> Nil

/// Reads the `SensedMaterial` property of `ControllerPartSensor`.
@external(javascript, "roblox:get", "SensedMaterial")
pub fn sensed_material(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> material.Material

/// Sets the `SensedMaterial` property of `ControllerPartSensor`.
@external(javascript, "roblox:set", "SensedMaterial")
pub fn set_sensed_material(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: material.Material,
) -> Nil

/// Reads the `SensedPart` property of `ControllerPartSensor`.
@external(javascript, "roblox:get_option", "SensedPart")
pub fn sensed_part(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Sets the `SensedPart` property of `ControllerPartSensor`.
@external(javascript, "roblox:set_option", "SensedPart")
pub fn set_sensed_part(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: Option(Instance(PVInstance(BasePart(sub_1)))),
) -> Nil

/// Reads the `SensorMode` property of `ControllerPartSensor`.
@external(javascript, "roblox:get", "SensorMode")
pub fn sensor_mode(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> sensor_mode.SensorMode

/// Sets the `SensorMode` property of `ControllerPartSensor`.
@external(javascript, "roblox:set", "SensorMode")
pub fn set_sensor_mode(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
  value value: sensor_mode.SensorMode,
) -> Nil

/// Calls `ControllerPartSensor:GetExtents`.
@external(javascript, "roblox:method_tuple", "GetExtents")
pub fn get_extents(
  self: Instance(SensorBase(ControllerSensor(ControllerPartSensor))),
) -> #(Vector3, Vector3)
