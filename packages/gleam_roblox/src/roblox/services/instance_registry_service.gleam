import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type InstanceRegistryService,
  type ScopedInstanceIdentity,
}

/// Class token for narrowing values to `InstanceRegistryService`.
pub fn class() -> ClassToken(Instance(InstanceRegistryService)) {
  types.class_token("InstanceRegistryService")
}

/// Returns the `InstanceRegistryService` singleton service.
@external(javascript, "roblox:service", "InstanceRegistryService")
pub fn service() -> Instance(InstanceRegistryService)

/// Calls `InstanceRegistryService:GetIdentity`.
@external(javascript, "roblox:method_option", "GetIdentity")
pub fn get_identity(
  self: Instance(InstanceRegistryService),
  scope_root scope_root: Instance(sub_1),
  instance instance: Instance(sub_2),
) -> Option(ScopedInstanceIdentity)
