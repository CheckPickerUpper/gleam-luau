import roblox/types.{type ClassToken, type Instance, type PermissionsService}

/// Class token for narrowing values to `PermissionsService`.
pub fn class() -> ClassToken(Instance(PermissionsService)) {
  types.class_token("PermissionsService")
}

/// Returns the `PermissionsService` singleton service.
@external(javascript, "roblox:service", "PermissionsService")
pub fn service() -> Instance(PermissionsService)
