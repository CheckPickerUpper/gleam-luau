import roblox/types.{
  type ClassToken, type Instance, type Translator, type Variant,
}

/// Class token for narrowing values to `Translator`.
pub fn class() -> ClassToken(Instance(Translator)) {
  types.class_token("Translator")
}

/// Reads the `LocaleId` property of `Translator`.
@external(javascript, "roblox:get", "LocaleId")
pub fn locale_id(self: Instance(Translator)) -> String

/// Calls `Translator:FormatByKey`.
@external(javascript, "roblox:method", "FormatByKey")
pub fn format_by_key(
  self: Instance(Translator),
  key key: String,
  args args: Variant,
) -> String

/// Calls `Translator:Translate`.
@external(javascript, "roblox:method", "Translate")
pub fn translate(
  self: Instance(Translator),
  context context: Instance(sub_1),
  text text: String,
) -> String
