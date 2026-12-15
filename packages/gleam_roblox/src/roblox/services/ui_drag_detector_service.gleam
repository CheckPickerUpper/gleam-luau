import roblox/types.{type ClassToken, type Instance, type UIDragDetectorService}

/// Class token for narrowing values to `UIDragDetectorService`.
pub fn class() -> ClassToken(Instance(UIDragDetectorService)) {
  types.class_token("UIDragDetectorService")
}

/// Returns the `UIDragDetectorService` singleton service.
@external(javascript, "roblox:service", "UIDragDetectorService")
pub fn service() -> Instance(UIDragDetectorService)
