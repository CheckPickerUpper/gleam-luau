import roblox/types.{
  type ClassToken, type Instance, type VoiceChatInternal, type Yield,
}

/// Class token for narrowing values to `VoiceChatInternal`.
pub fn class() -> ClassToken(Instance(VoiceChatInternal)) {
  types.class_token("VoiceChatInternal")
}

/// Returns the `VoiceChatInternal` singleton service.
@external(javascript, "roblox:service", "VoiceChatInternal")
pub fn service() -> Instance(VoiceChatInternal)

/// Calls `VoiceChatInternal:IsVoiceEnabledForUserIdAsync`.
@external(javascript, "roblox:yield_method", "IsVoiceEnabledForUserIdAsync")
pub fn is_voice_enabled_for_user_id_async(
  self: Instance(VoiceChatInternal),
  user_id user_id: Int,
  yield yield: Yield,
) -> Bool
