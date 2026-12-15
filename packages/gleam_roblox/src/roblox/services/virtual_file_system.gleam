import roblox/types.{type ClassToken, type Instance, type VirtualFileSystem}

/// Class token for narrowing values to `VirtualFileSystem`.
pub fn class() -> ClassToken(Instance(VirtualFileSystem)) {
  types.class_token("VirtualFileSystem")
}

/// Returns the `VirtualFileSystem` singleton service.
@external(javascript, "roblox:service", "VirtualFileSystem")
pub fn service() -> Instance(VirtualFileSystem)
