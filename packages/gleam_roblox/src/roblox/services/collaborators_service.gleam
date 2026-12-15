import roblox/types.{type ClassToken, type CollaboratorsService, type Instance}

/// Class token for narrowing values to `CollaboratorsService`.
pub fn class() -> ClassToken(Instance(CollaboratorsService)) {
  types.class_token("CollaboratorsService")
}

/// Returns the `CollaboratorsService` singleton service.
@external(javascript, "roblox:service", "CollaboratorsService")
pub fn service() -> Instance(CollaboratorsService)
