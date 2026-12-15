import roblox/types.{type ClassToken, type Instance, type ModelInfoService}

/// Class token for narrowing values to `ModelInfoService`.
pub fn class() -> ClassToken(Instance(ModelInfoService)) {
  types.class_token("ModelInfoService")
}

/// Returns the `ModelInfoService` singleton service.
@external(javascript, "roblox:service", "ModelInfoService")
pub fn service() -> Instance(ModelInfoService)
