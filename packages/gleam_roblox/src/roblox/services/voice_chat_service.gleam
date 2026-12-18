import roblox/enums/audio_api_rollout
import roblox/enums/voice_chat_distance_attenuation_type
import roblox/types.{
  type Array, type ClassToken, type Instance, type User, type Variant,
  type VoiceChatService, type Yield,
}

/// Class token for narrowing values to `VoiceChatService`.
pub fn class() -> ClassToken(Instance(VoiceChatService)) {
  types.class_token("VoiceChatService")
}

/// Returns the `VoiceChatService` singleton service.
@external(javascript, "roblox:service", "VoiceChatService")
pub fn service() -> Instance(VoiceChatService)

/// Reads the `DefaultDistanceAttenuation` property of `VoiceChatService`.
@external(javascript, "roblox:get", "DefaultDistanceAttenuation")
pub fn default_distance_attenuation(
  self: Instance(VoiceChatService),
) -> voice_chat_distance_attenuation_type.VoiceChatDistanceAttenuationType

/// Sets the `DefaultDistanceAttenuation` property of `VoiceChatService`.
@external(javascript, "roblox:set", "DefaultDistanceAttenuation")
pub fn set_default_distance_attenuation(
  self: Instance(VoiceChatService),
  value value: voice_chat_distance_attenuation_type.VoiceChatDistanceAttenuationType,
) -> Nil

/// Reads the `EnableDefaultVoice` property of `VoiceChatService`.
@external(javascript, "roblox:get", "EnableDefaultVoice")
pub fn enable_default_voice(self: Instance(VoiceChatService)) -> Bool

/// Sets the `EnableDefaultVoice` property of `VoiceChatService`.
@external(javascript, "roblox:set", "EnableDefaultVoice")
pub fn set_enable_default_voice(
  self: Instance(VoiceChatService),
  value value: Bool,
) -> Nil

/// Reads the `UseAudioApi` property of `VoiceChatService`.
@external(javascript, "roblox:get", "UseAudioApi")
pub fn use_audio_api(
  self: Instance(VoiceChatService),
) -> audio_api_rollout.AudioApiRollout

/// Sets the `UseAudioApi` property of `VoiceChatService`.
@external(javascript, "roblox:set", "UseAudioApi")
pub fn set_use_audio_api(
  self: Instance(VoiceChatService),
  value value: audio_api_rollout.AudioApiRollout,
) -> Nil

/// Calls `VoiceChatService:GetChatGroupsAsync`.
@external(javascript, "roblox:yield_method_array", "GetChatGroupsAsync")
pub fn get_chat_groups_async(
  self: Instance(VoiceChatService),
  players players: Array(Instance(sub_1)),
  yield yield: Yield,
) -> Array(Variant)

/// Calls `VoiceChatService:IsVoiceEnabledForUserIdAsync`.
@external(javascript, "roblox:yield_method", "IsVoiceEnabledForUserIdAsync")
pub fn is_voice_enabled_for_user_id_async(
  self: Instance(VoiceChatService),
  user_id user_id: User,
  yield yield: Yield,
) -> Bool
