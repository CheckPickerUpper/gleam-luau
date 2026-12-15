import roblox/types.{type ClassToken, type Instance, type UGCAvatarService}

/// Class token for narrowing values to `UGCAvatarService`.
pub fn class() -> ClassToken(Instance(UGCAvatarService)) {
  types.class_token("UGCAvatarService")
}

/// Returns the `UGCAvatarService` singleton service.
@external(javascript, "roblox:service", "UGCAvatarService")
pub fn service() -> Instance(UGCAvatarService)
