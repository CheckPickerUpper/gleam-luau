import roblox/types.{
  type ClassToken, type Instance, type MaterialGenerationService,
}

/// Class token for narrowing values to `MaterialGenerationService`.
pub fn class() -> ClassToken(Instance(MaterialGenerationService)) {
  types.class_token("MaterialGenerationService")
}

/// Returns the `MaterialGenerationService` singleton service.
@external(javascript, "roblox:service", "MaterialGenerationService")
pub fn service() -> Instance(MaterialGenerationService)
