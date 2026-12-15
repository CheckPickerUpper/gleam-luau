import roblox/types.{type ClassToken, type Instance, type StudioData}

/// Class token for narrowing values to `StudioData`.
pub fn class() -> ClassToken(Instance(StudioData)) {
  types.class_token("StudioData")
}

/// Returns the `StudioData` singleton service.
@external(javascript, "roblox:service", "StudioData")
pub fn service() -> Instance(StudioData)
