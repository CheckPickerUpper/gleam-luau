import roblox/types.{type ClassToken, type Instance, type PlayerHydrationService}

/// Class token for narrowing values to `PlayerHydrationService`.
pub fn class() -> ClassToken(Instance(PlayerHydrationService)) {
  types.class_token("PlayerHydrationService")
}

/// Returns the `PlayerHydrationService` singleton service.
@external(javascript, "roblox:service", "PlayerHydrationService")
pub fn service() -> Instance(PlayerHydrationService)
