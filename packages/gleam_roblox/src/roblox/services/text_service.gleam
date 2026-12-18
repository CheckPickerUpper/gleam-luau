import gleam/option.{type Option}
import roblox/enums/font
import roblox/enums/text_filter_context
import roblox/types.{
  type Array, type ClassToken, type ContentId, type Font,
  type GetTextBoundsParams, type Instance, type TextFilterResult,
  type TextFilterTranslatedResult, type TextService, type Variant, type Vector2,
  type Yield,
}

/// Class token for narrowing values to `TextService`.
pub fn class() -> ClassToken(Instance(TextService)) {
  types.class_token("TextService")
}

/// Returns the `TextService` singleton service.
@external(javascript, "roblox:service", "TextService")
pub fn service() -> Instance(TextService)

/// Calls `TextService:GetTextSize`.
@external(javascript, "roblox:method", "GetTextSize")
pub fn get_text_size(
  self: Instance(TextService),
  string string: String,
  font_size font_size: Int,
  font font: font.Font,
  frame_size frame_size: Vector2,
) -> Vector2

/// Calls `TextService:FilterAndTranslateStringAsync`.
@external(javascript, "roblox:yield_method_option", "FilterAndTranslateStringAsync")
pub fn filter_and_translate_string_async(
  self: Instance(TextService),
  string_to_filter string_to_filter: String,
  from_user_id from_user_id: Int,
  target_locales target_locales: Array(Variant),
  text_context text_context: text_filter_context.TextFilterContext,
  yield yield: Yield,
) -> Option(Instance(TextFilterTranslatedResult))

/// Calls `TextService:FilterStringAsync`.
@external(javascript, "roblox:yield_method_option", "FilterStringAsync")
pub fn filter_string_async(
  self: Instance(TextService),
  string_to_filter string_to_filter: String,
  from_user_id from_user_id: Int,
  text_context text_context: text_filter_context.TextFilterContext,
  yield yield: Yield,
) -> Option(Instance(TextFilterResult))

/// Calls `TextService:GetFamilyInfoAsync`.
@external(javascript, "roblox:yield_method", "GetFamilyInfoAsync")
pub fn get_family_info_async(
  self: Instance(TextService),
  asset_id asset_id: ContentId,
  yield yield: Yield,
) -> Variant

/// Calls `TextService:GetTextBoundsAsync`.
@external(javascript, "roblox:yield_method", "GetTextBoundsAsync")
pub fn get_text_bounds_async(
  self: Instance(TextService),
  params params: Instance(GetTextBoundsParams),
  yield yield: Yield,
) -> Vector2

/// Calls `TextService:GetTextSizeOffsetAsync`.
@external(javascript, "roblox:yield_method", "GetTextSizeOffsetAsync")
pub fn get_text_size_offset_async(
  self: Instance(TextService),
  font_size font_size: Int,
  font font: Font,
  yield yield: Yield,
) -> Float
