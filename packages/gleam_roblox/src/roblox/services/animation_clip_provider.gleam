import gleam/option.{type Option}
import roblox/types.{
  type AnimationClip, type AnimationClipProvider, type Array, type ClassToken,
  type ClipEvaluator, type Content, type ContentId, type Instance, type Signal,
  type Unknown, type User, type Variant, type Yield,
}

/// Class token for narrowing values to `AnimationClipProvider`.
pub fn class() -> ClassToken(Instance(AnimationClipProvider)) {
  types.class_token("AnimationClipProvider")
}

/// Returns the `AnimationClipProvider` singleton service.
@external(javascript, "roblox:service", "AnimationClipProvider")
pub fn service() -> Instance(AnimationClipProvider)

/// Calls `AnimationClipProvider:GetAnimatedImageClipsChangedSignal`.
@external(javascript, "roblox:method", "GetAnimatedImageClipsChangedSignal")
pub fn get_animated_image_clips_changed_signal(
  self: Instance(AnimationClipProvider),
  content content: Content,
) -> Signal(Variant)

/// Calls `AnimationClipProvider:RegisterActiveAnimationClip`.
@external(javascript, "roblox:method", "RegisterActiveAnimationClip")
pub fn register_active_animation_clip(
  self: Instance(AnimationClipProvider),
  animation_clip animation_clip: Instance(AnimationClip(sub_1)),
) -> ContentId

/// Calls `AnimationClipProvider:RegisterAnimationClip`.
@external(javascript, "roblox:method", "RegisterAnimationClip")
pub fn register_animation_clip(
  self: Instance(AnimationClipProvider),
  animation_clip animation_clip: Instance(AnimationClip(sub_1)),
) -> ContentId

/// Calls `AnimationClipProvider:AddAnimatedImageClipAsync`.
@external(javascript, "roblox:yield_method", "AddAnimatedImageClipAsync")
pub fn add_animated_image_clip_async(
  self: Instance(AnimationClipProvider),
  content content: Content,
  clip_name clip_name: String,
  frames frames: Array(Variant),
  yield yield: Yield,
) -> Nil

/// Calls `AnimationClipProvider:GetAnimatedImageClipFramesAsync`.
@external(javascript, "roblox:yield_method_array", "GetAnimatedImageClipFramesAsync")
pub fn get_animated_image_clip_frames_async(
  self: Instance(AnimationClipProvider),
  content content: Content,
  clip_name clip_name: String,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AnimationClipProvider:GetAnimatedImageClipsAsync`.
@external(javascript, "roblox:yield_method_array", "GetAnimatedImageClipsAsync")
pub fn get_animated_image_clips_async(
  self: Instance(AnimationClipProvider),
  content content: Content,
  yield yield: Yield,
) -> Array(Variant)

/// Calls `AnimationClipProvider:GetAnimatedImageFrameIndexAtTimeAsync`.
@external(javascript, "roblox:yield_method", "GetAnimatedImageFrameIndexAtTimeAsync")
pub fn get_animated_image_frame_index_at_time_async(
  self: Instance(AnimationClipProvider),
  content content: Content,
  clip_name clip_name: String,
  time_position time_position: Float,
  yield yield: Yield,
) -> Int

/// Calls `AnimationClipProvider:GetAnimationClipAsync`.
@external(javascript, "roblox:yield_method_option", "GetAnimationClipAsync")
pub fn get_animation_clip_async(
  self: Instance(AnimationClipProvider),
  asset_id asset_id: ContentId,
  yield yield: Yield,
) -> Option(Instance(AnimationClip(Unknown)))

/// Calls `AnimationClipProvider:GetAnimationsAsync`.
@external(javascript, "roblox:yield_method_option", "GetAnimationsAsync")
pub fn get_animations_async(
  self: Instance(AnimationClipProvider),
  user_id user_id: User,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `AnimationClipProvider:GetClipEvaluatorAsync`.
@external(javascript, "roblox:yield_method", "GetClipEvaluatorAsync")
pub fn get_clip_evaluator_async(
  self: Instance(AnimationClipProvider),
  asset_id asset_id: ContentId,
  yield yield: Yield,
) -> ClipEvaluator
