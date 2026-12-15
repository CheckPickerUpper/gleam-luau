import roblox/types.{
  type ClassToken, type Instance, type TemporaryCageMeshProvider,
}

/// Class token for narrowing values to `TemporaryCageMeshProvider`.
pub fn class() -> ClassToken(Instance(TemporaryCageMeshProvider)) {
  types.class_token("TemporaryCageMeshProvider")
}

/// Returns the `TemporaryCageMeshProvider` singleton service.
@external(javascript, "roblox:service", "TemporaryCageMeshProvider")
pub fn service() -> Instance(TemporaryCageMeshProvider)
