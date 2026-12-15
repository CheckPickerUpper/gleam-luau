import roblox/types.{
  type ClassToken, type Instance, type SlimAnimationReplicationService,
}

/// Class token for narrowing values to `SlimAnimationReplicationService`.
pub fn class() -> ClassToken(Instance(SlimAnimationReplicationService)) {
  types.class_token("SlimAnimationReplicationService")
}

/// Returns the `SlimAnimationReplicationService` singleton service.
@external(javascript, "roblox:service", "SlimAnimationReplicationService")
pub fn service() -> Instance(SlimAnimationReplicationService)
