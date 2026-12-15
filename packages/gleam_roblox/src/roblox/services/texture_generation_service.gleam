import roblox/types.{
  type ClassToken, type Instance, type TextureGenerationService,
}

/// Class token for narrowing values to `TextureGenerationService`.
pub fn class() -> ClassToken(Instance(TextureGenerationService)) {
  types.class_token("TextureGenerationService")
}

/// Returns the `TextureGenerationService` singleton service.
@external(javascript, "roblox:service", "TextureGenerationService")
pub fn service() -> Instance(TextureGenerationService)
