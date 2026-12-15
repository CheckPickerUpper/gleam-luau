import roblox/types.{type ClassToken, type Instance, type PlayerEmulatorService}

/// Class token for narrowing values to `PlayerEmulatorService`.
pub fn class() -> ClassToken(Instance(PlayerEmulatorService)) {
  types.class_token("PlayerEmulatorService")
}

/// Returns the `PlayerEmulatorService` singleton service.
@external(javascript, "roblox:service", "PlayerEmulatorService")
pub fn service() -> Instance(PlayerEmulatorService)
