import roblox/types.{
  type ClassToken, type Instance, type TextFilterResult, type Yield,
}

/// Class token for narrowing values to `TextFilterResult`.
pub fn class() -> ClassToken(Instance(TextFilterResult)) {
  types.class_token("TextFilterResult")
}

/// Calls `TextFilterResult:GetNonChatStringForBroadcastAsync`.
@external(javascript, "roblox:yield_method", "GetNonChatStringForBroadcastAsync")
pub fn get_non_chat_string_for_broadcast_async(
  self: Instance(TextFilterResult),
  yield yield: Yield,
) -> String

/// Calls `TextFilterResult:GetNonChatStringForUserAsync`.
@external(javascript, "roblox:yield_method", "GetNonChatStringForUserAsync")
pub fn get_non_chat_string_for_user_async(
  self: Instance(TextFilterResult),
  to_user_id to_user_id: Int,
  yield yield: Yield,
) -> String
