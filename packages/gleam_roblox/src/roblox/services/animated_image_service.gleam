import roblox/types.{type AnimatedImageService, type ClassToken, type Instance}

/// Class token for narrowing values to `AnimatedImageService`.
pub fn class() -> ClassToken(Instance(AnimatedImageService)) {
  types.class_token("AnimatedImageService")
}

/// Returns the `AnimatedImageService` singleton service.
@external(javascript, "roblox:service", "AnimatedImageService")
pub fn service() -> Instance(AnimatedImageService)
