import roblox/types.{type ClassToken, type GameSettings, type Instance}

/// Class token for narrowing values to `GameSettings`.
pub fn class() -> ClassToken(Instance(GameSettings)) {
  types.class_token("GameSettings")
}

/// Returns the `GameSettings` singleton service.
@external(javascript, "roblox:service", "GameSettings")
pub fn service() -> Instance(GameSettings)
