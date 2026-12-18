import roblox/types.{
  type AnimationClip, type Array, type ClassToken, type Instance,
  type KeyframeSequence, type Unknown,
}

/// Class token for narrowing values to `KeyframeSequence`.
pub fn class() -> ClassToken(Instance(AnimationClip(KeyframeSequence))) {
  types.class_token("KeyframeSequence")
}

/// Creates a new `KeyframeSequence` instance.
@external(javascript, "roblox:new", "KeyframeSequence")
pub fn new() -> Instance(AnimationClip(KeyframeSequence))

/// Calls `KeyframeSequence:AddKeyframe`.
@external(javascript, "roblox:method", "AddKeyframe")
pub fn add_keyframe(
  self: Instance(AnimationClip(KeyframeSequence)),
  keyframe keyframe: Instance(sub_1),
) -> Nil

/// Calls `KeyframeSequence:GetKeyframes`.
@external(javascript, "roblox:method_array", "GetKeyframes")
pub fn get_keyframes(
  self: Instance(AnimationClip(KeyframeSequence)),
) -> Array(Instance(Unknown))

/// Calls `KeyframeSequence:RemoveKeyframe`.
@external(javascript, "roblox:method", "RemoveKeyframe")
pub fn remove_keyframe(
  self: Instance(AnimationClip(KeyframeSequence)),
  keyframe keyframe: Instance(sub_1),
) -> Nil
