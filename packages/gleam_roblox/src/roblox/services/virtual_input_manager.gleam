import roblox/types.{type ClassToken, type Instance, type VirtualInputManager}

/// Class token for narrowing values to `VirtualInputManager`.
pub fn class() -> ClassToken(Instance(VirtualInputManager)) {
  types.class_token("VirtualInputManager")
}

/// Creates a new `VirtualInputManager` instance.
@external(javascript, "roblox:new", "VirtualInputManager")
pub fn new() -> Instance(VirtualInputManager)

/// Returns the `VirtualInputManager` singleton service.
@external(javascript, "roblox:service", "VirtualInputManager")
pub fn service() -> Instance(VirtualInputManager)
