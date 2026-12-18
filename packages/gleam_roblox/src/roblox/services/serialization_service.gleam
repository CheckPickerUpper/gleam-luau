import roblox/enums/serialization_format
import roblox/types.{
  type Array, type ClassToken, type Instance, type LuauBuffer,
  type SerializationService, type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `SerializationService`.
pub fn class() -> ClassToken(Instance(SerializationService)) {
  types.class_token("SerializationService")
}

/// Returns the `SerializationService` singleton service.
@external(javascript, "roblox:service", "SerializationService")
pub fn service() -> Instance(SerializationService)

/// Calls `SerializationService:DeserializeValue`.
@external(javascript, "roblox:method", "DeserializeValue")
pub fn deserialize_value(
  self: Instance(SerializationService),
  buffer buffer: LuauBuffer,
  format format: serialization_format.SerializationFormat,
) -> Variant

/// Calls `SerializationService:SerializeValue`.
@external(javascript, "roblox:method", "SerializeValue")
pub fn serialize_value(
  self: Instance(SerializationService),
  value value: Variant,
  format format: serialization_format.SerializationFormat,
) -> LuauBuffer

/// Calls `SerializationService:DeserializeInstancesAsync`.
@external(javascript, "roblox:yield_method_array", "DeserializeInstancesAsync")
pub fn deserialize_instances_async(
  self: Instance(SerializationService),
  buffer buffer: LuauBuffer,
  yield yield: Yield,
) -> Array(Instance(Unknown))

/// Calls `SerializationService:SerializeInstancesAsync`.
@external(javascript, "roblox:yield_method", "SerializeInstancesAsync")
pub fn serialize_instances_async(
  self: Instance(SerializationService),
  input_instances input_instances: Array(Instance(sub_1)),
  yield yield: Yield,
) -> LuauBuffer
