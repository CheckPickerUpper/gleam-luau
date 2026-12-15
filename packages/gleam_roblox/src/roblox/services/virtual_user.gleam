import roblox/types.{type ClassToken, type Instance, type VirtualUser}

/// Class token for narrowing values to `VirtualUser`.
pub fn class() -> ClassToken(Instance(VirtualUser)) {
  types.class_token("VirtualUser")
}

/// Returns the `VirtualUser` singleton service.
@external(javascript, "roblox:service", "VirtualUser")
pub fn service() -> Instance(VirtualUser)
