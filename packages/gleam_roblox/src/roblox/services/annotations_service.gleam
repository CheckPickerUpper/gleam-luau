import roblox/types.{type AnnotationsService, type ClassToken, type Instance}

/// Class token for narrowing values to `AnnotationsService`.
pub fn class() -> ClassToken(Instance(AnnotationsService)) {
  types.class_token("AnnotationsService")
}

/// Returns the `AnnotationsService` singleton service.
@external(javascript, "roblox:service", "AnnotationsService")
pub fn service() -> Instance(AnnotationsService)
