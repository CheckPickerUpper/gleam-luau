import roblox/types.{type ClassToken, type Instance, type SlimReplicationService}

/// Class token for narrowing values to `SlimReplicationService`.
pub fn class() -> ClassToken(Instance(SlimReplicationService)) {
  types.class_token("SlimReplicationService")
}

/// Returns the `SlimReplicationService` singleton service.
@external(javascript, "roblox:service", "SlimReplicationService")
pub fn service() -> Instance(SlimReplicationService)
