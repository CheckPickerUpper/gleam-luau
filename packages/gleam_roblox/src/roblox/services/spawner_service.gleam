import roblox/types.{type ClassToken, type Instance, type SpawnerService}

/// Class token for narrowing values to `SpawnerService`.
pub fn class() -> ClassToken(Instance(SpawnerService)) {
  types.class_token("SpawnerService")
}

/// Returns the `SpawnerService` singleton service.
@external(javascript, "roblox:service", "SpawnerService")
pub fn service() -> Instance(SpawnerService)
