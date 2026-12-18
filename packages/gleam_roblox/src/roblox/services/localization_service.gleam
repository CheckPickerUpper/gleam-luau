import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type Instance, type LocalizationService,
  type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `LocalizationService`.
pub fn class() -> ClassToken(Instance(LocalizationService)) {
  types.class_token("LocalizationService")
}

/// Returns the `LocalizationService` singleton service.
@external(javascript, "roblox:service", "LocalizationService")
pub fn service() -> Instance(LocalizationService)

/// Reads the `RobloxLocaleId` property of `LocalizationService`.
@external(javascript, "roblox:get", "RobloxLocaleId")
pub fn roblox_locale_id(self: Instance(LocalizationService)) -> String

/// Reads the `SystemLocaleId` property of `LocalizationService`.
@external(javascript, "roblox:get", "SystemLocaleId")
pub fn system_locale_id(self: Instance(LocalizationService)) -> String

/// Calls `LocalizationService:GetCorescriptLocalizations`.
@external(javascript, "roblox:method_array", "GetCorescriptLocalizations")
pub fn get_corescript_localizations(
  self: Instance(LocalizationService),
) -> Array(Instance(Unknown))

/// Calls `LocalizationService:GetTableEntries`.
@external(javascript, "roblox:method_array", "GetTableEntries")
pub fn get_table_entries(
  self: Instance(LocalizationService),
  instance instance: Instance(sub_1),
) -> Array(Variant)

/// Calls `LocalizationService:GetCountryRegionForPlayerAsync`.
@external(javascript, "roblox:yield_method", "GetCountryRegionForPlayerAsync")
pub fn get_country_region_for_player_async(
  self: Instance(LocalizationService),
  player player: Instance(sub_1),
  yield yield: Yield,
) -> String

/// Calls `LocalizationService:GetTranslatorForLocaleAsync`.
@external(javascript, "roblox:yield_method_option", "GetTranslatorForLocaleAsync")
pub fn get_translator_for_locale_async(
  self: Instance(LocalizationService),
  locale locale: String,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `LocalizationService:GetTranslatorForPlayerAsync`.
@external(javascript, "roblox:yield_method_option", "GetTranslatorForPlayerAsync")
pub fn get_translator_for_player_async(
  self: Instance(LocalizationService),
  player player: Instance(sub_1),
  yield yield: Yield,
) -> Option(Instance(Unknown))
