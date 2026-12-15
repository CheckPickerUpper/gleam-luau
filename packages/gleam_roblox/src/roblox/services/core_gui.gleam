import roblox/types.{
  type BasePlayerGui, type ClassToken, type CoreGui, type Instance,
}

/// Class token for narrowing values to `CoreGui`.
pub fn class() -> ClassToken(Instance(BasePlayerGui(CoreGui))) {
  types.class_token("CoreGui")
}

/// Returns the `CoreGui` singleton service.
@external(javascript, "roblox:service", "CoreGui")
pub fn service() -> Instance(BasePlayerGui(CoreGui))

/// Reads the `Version` property of `CoreGui`.
@external(javascript, "roblox:get", "Version")
pub fn version(self: Instance(BasePlayerGui(CoreGui))) -> Int
