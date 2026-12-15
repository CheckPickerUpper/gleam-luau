import roblox/types.{type ClassToken, type Instance, type PlayerDataService}

/// Class token for narrowing values to `PlayerDataService`.
pub fn class() -> ClassToken(Instance(PlayerDataService)) {
  types.class_token("PlayerDataService")
}

/// Returns the `PlayerDataService` singleton service.
@external(javascript, "roblox:service", "PlayerDataService")
pub fn service() -> Instance(PlayerDataService)
