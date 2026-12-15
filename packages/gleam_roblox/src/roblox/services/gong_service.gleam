import roblox/types.{type ClassToken, type GongService, type Instance}

/// Class token for narrowing values to `GongService`.
pub fn class() -> ClassToken(Instance(GongService)) {
  types.class_token("GongService")
}

/// Returns the `GongService` singleton service.
@external(javascript, "roblox:service", "GongService")
pub fn service() -> Instance(GongService)
