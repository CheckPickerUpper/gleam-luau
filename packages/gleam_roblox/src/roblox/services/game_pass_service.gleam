import roblox/types.{type ClassToken, type GamePassService, type Instance}

/// Class token for narrowing values to `GamePassService`.
pub fn class() -> ClassToken(Instance(GamePassService)) {
  types.class_token("GamePassService")
}

/// Returns the `GamePassService` singleton service.
@external(javascript, "roblox:service", "GamePassService")
pub fn service() -> Instance(GamePassService)
