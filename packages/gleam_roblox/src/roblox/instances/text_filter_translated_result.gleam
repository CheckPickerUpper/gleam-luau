import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type TextFilterResult,
  type TextFilterTranslatedResult, type Variant,
}

/// Class token for narrowing values to `TextFilterTranslatedResult`.
pub fn class() -> ClassToken(Instance(TextFilterTranslatedResult)) {
  types.class_token("TextFilterTranslatedResult")
}

/// Reads the `SourceLanguage` property of `TextFilterTranslatedResult`.
@external(javascript, "roblox:get", "SourceLanguage")
pub fn source_language(self: Instance(TextFilterTranslatedResult)) -> String

/// Reads the `SourceText` property of `TextFilterTranslatedResult`.
@external(javascript, "roblox:get_option", "SourceText")
pub fn source_text(
  self: Instance(TextFilterTranslatedResult),
) -> Option(Instance(TextFilterResult))

/// Calls `TextFilterTranslatedResult:GetTranslationForLocale`.
@external(javascript, "roblox:method_option", "GetTranslationForLocale")
pub fn get_translation_for_locale(
  self: Instance(TextFilterTranslatedResult),
  locale locale: String,
) -> Option(Instance(TextFilterResult))

/// Calls `TextFilterTranslatedResult:GetTranslations`.
@external(javascript, "roblox:method", "GetTranslations")
pub fn get_translations(self: Instance(TextFilterTranslatedResult)) -> Variant
