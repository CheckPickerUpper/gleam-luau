import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type ContentId, type Instance, type KeyframeSequenceProvider,
  type Unknown, type User, type Yield,
}

/// Class token for narrowing values to `KeyframeSequenceProvider`.
pub fn class() -> ClassToken(Instance(KeyframeSequenceProvider)) {
  types.class_token("KeyframeSequenceProvider")
}

/// Returns the `KeyframeSequenceProvider` singleton service.
@external(javascript, "roblox:service", "KeyframeSequenceProvider")
pub fn service() -> Instance(KeyframeSequenceProvider)

/// Calls `KeyframeSequenceProvider:RegisterActiveKeyframeSequence`.
@external(javascript, "roblox:method", "RegisterActiveKeyframeSequence")
pub fn register_active_keyframe_sequence(
  self: Instance(KeyframeSequenceProvider),
  keyframe_sequence keyframe_sequence: Instance(sub_1),
) -> ContentId

/// Calls `KeyframeSequenceProvider:RegisterKeyframeSequence`.
@external(javascript, "roblox:method", "RegisterKeyframeSequence")
pub fn register_keyframe_sequence(
  self: Instance(KeyframeSequenceProvider),
  keyframe_sequence keyframe_sequence: Instance(sub_1),
) -> ContentId

/// Calls `KeyframeSequenceProvider:GetAnimationsAsync`.
@external(javascript, "roblox:yield_method_option", "GetAnimationsAsync")
pub fn get_animations_async(
  self: Instance(KeyframeSequenceProvider),
  user_id user_id: User,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `KeyframeSequenceProvider:GetKeyframeSequenceAsync`.
@external(javascript, "roblox:yield_method_option", "GetKeyframeSequenceAsync")
pub fn get_keyframe_sequence_async(
  self: Instance(KeyframeSequenceProvider),
  asset_id asset_id: ContentId,
  yield yield: Yield,
) -> Option(Instance(Unknown))
