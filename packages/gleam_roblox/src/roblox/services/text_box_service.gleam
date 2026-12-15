import roblox/types.{type ClassToken, type Instance, type TextBoxService}

/// Class token for narrowing values to `TextBoxService`.
pub fn class() -> ClassToken(Instance(TextBoxService)) {
  types.class_token("TextBoxService")
}

/// Returns the `TextBoxService` singleton service.
@external(javascript, "roblox:service", "TextBoxService")
pub fn service() -> Instance(TextBoxService)
