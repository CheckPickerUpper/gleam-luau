import roblox/types.{type ClassToken, type Instance, type ReplicatedFirst}

/// Class token for narrowing values to `ReplicatedFirst`.
pub fn class() -> ClassToken(Instance(ReplicatedFirst)) {
  types.class_token("ReplicatedFirst")
}

/// Returns the `ReplicatedFirst` singleton service.
@external(javascript, "roblox:service", "ReplicatedFirst")
pub fn service() -> Instance(ReplicatedFirst)

/// Calls `ReplicatedFirst:RemoveDefaultLoadingScreen`.
@external(javascript, "roblox:method", "RemoveDefaultLoadingScreen")
pub fn remove_default_loading_screen(self: Instance(ReplicatedFirst)) -> Nil
