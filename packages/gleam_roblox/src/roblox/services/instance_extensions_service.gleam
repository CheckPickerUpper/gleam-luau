import roblox/types.{
  type ClassToken, type Instance, type InstanceExtensionsService,
}

/// Class token for narrowing values to `InstanceExtensionsService`.
pub fn class() -> ClassToken(Instance(InstanceExtensionsService)) {
  types.class_token("InstanceExtensionsService")
}

/// Returns the `InstanceExtensionsService` singleton service.
@external(javascript, "roblox:service", "InstanceExtensionsService")
pub fn service() -> Instance(InstanceExtensionsService)
