import roblox/types.{type ClassToken, type FlagStandService, type Instance}

/// Class token for narrowing values to `FlagStandService`.
pub fn class() -> ClassToken(Instance(FlagStandService)) {
  types.class_token("FlagStandService")
}

/// Returns the `FlagStandService` singleton service.
@external(javascript, "roblox:service", "FlagStandService")
pub fn service() -> Instance(FlagStandService)
