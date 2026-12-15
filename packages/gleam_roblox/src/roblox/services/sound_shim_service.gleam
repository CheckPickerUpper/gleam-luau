import roblox/types.{type ClassToken, type Instance, type SoundShimService}

/// Class token for narrowing values to `SoundShimService`.
pub fn class() -> ClassToken(Instance(SoundShimService)) {
  types.class_token("SoundShimService")
}

/// Returns the `SoundShimService` singleton service.
@external(javascript, "roblox:service", "SoundShimService")
pub fn service() -> Instance(SoundShimService)
