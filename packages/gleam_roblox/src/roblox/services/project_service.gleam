import roblox/types.{type ClassToken, type Instance, type ProjectService}

/// Class token for narrowing values to `ProjectService`.
pub fn class() -> ClassToken(Instance(ProjectService)) {
  types.class_token("ProjectService")
}

/// Returns the `ProjectService` singleton service.
@external(javascript, "roblox:service", "ProjectService")
pub fn service() -> Instance(ProjectService)
