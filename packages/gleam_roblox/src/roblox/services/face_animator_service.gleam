import roblox/types.{type ClassToken, type FaceAnimatorService, type Instance}

/// Class token for narrowing values to `FaceAnimatorService`.
pub fn class() -> ClassToken(Instance(FaceAnimatorService)) {
  types.class_token("FaceAnimatorService")
}

/// Returns the `FaceAnimatorService` singleton service.
@external(javascript, "roblox:service", "FaceAnimatorService")
pub fn service() -> Instance(FaceAnimatorService)
