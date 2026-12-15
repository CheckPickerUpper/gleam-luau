import roblox/types.{type ClassToken, type CrossDMCommandService, type Instance}

/// Class token for narrowing values to `CrossDMCommandService`.
pub fn class() -> ClassToken(Instance(CrossDMCommandService)) {
  types.class_token("CrossDMCommandService")
}

/// Returns the `CrossDMCommandService` singleton service.
@external(javascript, "roblox:service", "CrossDMCommandService")
pub fn service() -> Instance(CrossDMCommandService)
