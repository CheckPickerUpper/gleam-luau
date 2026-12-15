import roblox/types.{
  type BackendReplicatedStorage, type ClassToken, type Instance,
}

/// Class token for narrowing values to `BackendReplicatedStorage`.
pub fn class() -> ClassToken(Instance(BackendReplicatedStorage)) {
  types.class_token("BackendReplicatedStorage")
}

/// Returns the `BackendReplicatedStorage` singleton service.
@external(javascript, "roblox:service", "BackendReplicatedStorage")
pub fn service() -> Instance(BackendReplicatedStorage)
