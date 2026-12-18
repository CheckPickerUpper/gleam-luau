import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type Instance, type ReflectionService,
  type Variant,
}

/// Class token for narrowing values to `ReflectionService`.
pub fn class() -> ClassToken(Instance(ReflectionService)) {
  types.class_token("ReflectionService")
}

/// Returns the `ReflectionService` singleton service.
@external(javascript, "roblox:service", "ReflectionService")
pub fn service() -> Instance(ReflectionService)

/// Calls `ReflectionService:GetClass`.
@external(javascript, "roblox:method_option", "GetClass")
pub fn get_class(
  self: Instance(ReflectionService),
  class_name class_name: String,
  filter filter: Variant,
) -> Option(Variant)

/// Calls `ReflectionService:GetClasses`.
@external(javascript, "roblox:method_array", "GetClasses")
pub fn get_classes(
  self: Instance(ReflectionService),
  filter filter: Variant,
) -> Array(Variant)

/// Calls `ReflectionService:GetEventsOfClass`.
@external(javascript, "roblox:method_array", "GetEventsOfClass")
pub fn get_events_of_class(
  self: Instance(ReflectionService),
  class_name class_name: String,
  filter filter: Variant,
) -> Array(Variant)

/// Calls `ReflectionService:GetMethodsOfClass`.
@external(javascript, "roblox:method_array", "GetMethodsOfClass")
pub fn get_methods_of_class(
  self: Instance(ReflectionService),
  class_name class_name: String,
  filter filter: Variant,
) -> Array(Variant)

/// Calls `ReflectionService:GetPropertiesOfClass`.
@external(javascript, "roblox:method_array", "GetPropertiesOfClass")
pub fn get_properties_of_class(
  self: Instance(ReflectionService),
  class_name class_name: String,
  filter filter: Variant,
) -> Array(Variant)
