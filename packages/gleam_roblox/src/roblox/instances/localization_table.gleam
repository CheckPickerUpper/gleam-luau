import gleam/option.{type Option}
import roblox/types.{
  type Array, type ClassToken, type Instance, type LocalizationTable,
  type Unknown, type Variant,
}

/// Class token for narrowing values to `LocalizationTable`.
pub fn class() -> ClassToken(Instance(LocalizationTable)) {
  types.class_token("LocalizationTable")
}

/// Creates a new `LocalizationTable` instance.
@external(javascript, "roblox:new", "LocalizationTable")
pub fn new() -> Instance(LocalizationTable)

/// Reads the `SourceLocaleId` property of `LocalizationTable`.
@external(javascript, "roblox:get", "SourceLocaleId")
pub fn source_locale_id(self: Instance(LocalizationTable)) -> String

/// Sets the `SourceLocaleId` property of `LocalizationTable`.
@external(javascript, "roblox:set", "SourceLocaleId")
pub fn set_source_locale_id(
  self: Instance(LocalizationTable),
  value value: String,
) -> Nil

/// Calls `LocalizationTable:GetEntries`.
@external(javascript, "roblox:method_array", "GetEntries")
pub fn get_entries(self: Instance(LocalizationTable)) -> Array(Variant)

/// Calls `LocalizationTable:GetTranslator`.
@external(javascript, "roblox:method_option", "GetTranslator")
pub fn get_translator(
  self: Instance(LocalizationTable),
  locale_id locale_id: String,
) -> Option(Instance(Unknown))

/// Calls `LocalizationTable:RemoveEntry`.
@external(javascript, "roblox:method", "RemoveEntry")
pub fn remove_entry(
  self: Instance(LocalizationTable),
  key key: String,
  source source: String,
  context context: String,
) -> Nil

/// Calls `LocalizationTable:RemoveEntryValue`.
@external(javascript, "roblox:method", "RemoveEntryValue")
pub fn remove_entry_value(
  self: Instance(LocalizationTable),
  key key: String,
  source source: String,
  context context: String,
  locale_id locale_id: String,
) -> Nil

/// Calls `LocalizationTable:RemoveTargetLocale`.
@external(javascript, "roblox:method", "RemoveTargetLocale")
pub fn remove_target_locale(
  self: Instance(LocalizationTable),
  locale_id locale_id: String,
) -> Nil

/// Calls `LocalizationTable:SetEntries`.
@external(javascript, "roblox:method", "SetEntries")
pub fn set_entries(
  self: Instance(LocalizationTable),
  entries entries: Variant,
) -> Nil

/// Calls `LocalizationTable:SetEntryContext`.
@external(javascript, "roblox:method", "SetEntryContext")
pub fn set_entry_context(
  self: Instance(LocalizationTable),
  key key: String,
  source source: String,
  context context: String,
  new_context new_context: String,
) -> Nil

/// Calls `LocalizationTable:SetEntryExample`.
@external(javascript, "roblox:method", "SetEntryExample")
pub fn set_entry_example(
  self: Instance(LocalizationTable),
  key key: String,
  source source: String,
  context context: String,
  example example: String,
) -> Nil

/// Calls `LocalizationTable:SetEntryKey`.
@external(javascript, "roblox:method", "SetEntryKey")
pub fn set_entry_key(
  self: Instance(LocalizationTable),
  key key: String,
  source source: String,
  context context: String,
  new_key new_key: String,
) -> Nil

/// Calls `LocalizationTable:SetEntrySource`.
@external(javascript, "roblox:method", "SetEntrySource")
pub fn set_entry_source(
  self: Instance(LocalizationTable),
  key key: String,
  source source: String,
  context context: String,
  new_source new_source: String,
) -> Nil

/// Calls `LocalizationTable:SetEntryValue`.
@external(javascript, "roblox:method", "SetEntryValue")
pub fn set_entry_value(
  self: Instance(LocalizationTable),
  key key: String,
  source source: String,
  context context: String,
  locale_id locale_id: String,
  text text: String,
) -> Nil
