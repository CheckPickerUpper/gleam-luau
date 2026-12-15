import roblox/types.{
  type ClassToken, type Instance, type TextGenerator, type Variant, type Yield,
}

/// Class token for narrowing values to `TextGenerator`.
pub fn class() -> ClassToken(Instance(TextGenerator)) {
  types.class_token("TextGenerator")
}

/// Creates a new `TextGenerator` instance.
@external(javascript, "roblox:new", "TextGenerator")
pub fn new() -> Instance(TextGenerator)

/// Reads the `Seed` property of `TextGenerator`.
@external(javascript, "roblox:get", "Seed")
pub fn seed(self: Instance(TextGenerator)) -> Int

/// Sets the `Seed` property of `TextGenerator`.
@external(javascript, "roblox:set", "Seed")
pub fn set_seed(self: Instance(TextGenerator), value value: Int) -> Nil

/// Reads the `SystemPrompt` property of `TextGenerator`.
@external(javascript, "roblox:get", "SystemPrompt")
pub fn system_prompt(self: Instance(TextGenerator)) -> String

/// Sets the `SystemPrompt` property of `TextGenerator`.
@external(javascript, "roblox:set", "SystemPrompt")
pub fn set_system_prompt(
  self: Instance(TextGenerator),
  value value: String,
) -> Nil

/// Reads the `Temperature` property of `TextGenerator`.
@external(javascript, "roblox:get", "Temperature")
pub fn temperature(self: Instance(TextGenerator)) -> Float

/// Sets the `Temperature` property of `TextGenerator`.
@external(javascript, "roblox:set", "Temperature")
pub fn set_temperature(self: Instance(TextGenerator), value value: Float) -> Nil

/// Reads the `TopP` property of `TextGenerator`.
@external(javascript, "roblox:get", "TopP")
pub fn top_p(self: Instance(TextGenerator)) -> Float

/// Sets the `TopP` property of `TextGenerator`.
@external(javascript, "roblox:set", "TopP")
pub fn set_top_p(self: Instance(TextGenerator), value value: Float) -> Nil

/// Calls `TextGenerator:GenerateTextAsync`.
@external(javascript, "roblox:yield_method", "GenerateTextAsync")
pub fn generate_text_async(
  self: Instance(TextGenerator),
  request request: Variant,
  yield yield: Yield,
) -> Variant
