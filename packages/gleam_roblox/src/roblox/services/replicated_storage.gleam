import roblox/types.{type ClassToken, type Instance, type ReplicatedStorage}

/// Class token for narrowing values to `ReplicatedStorage`.
pub fn class() -> ClassToken(Instance(ReplicatedStorage)) {
  types.class_token("ReplicatedStorage")
}

/// Returns the `ReplicatedStorage` singleton service.
@external(javascript, "roblox:service", "ReplicatedStorage")
pub fn service() -> Instance(ReplicatedStorage)
