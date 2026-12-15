import roblox/types.{
  type ClassToken, type Instance, type RobloxReplicatedStorage,
}

/// Class token for narrowing values to `RobloxReplicatedStorage`.
pub fn class() -> ClassToken(Instance(RobloxReplicatedStorage)) {
  types.class_token("RobloxReplicatedStorage")
}

/// Returns the `RobloxReplicatedStorage` singleton service.
@external(javascript, "roblox:service", "RobloxReplicatedStorage")
pub fn service() -> Instance(RobloxReplicatedStorage)
