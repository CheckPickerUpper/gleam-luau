import gleam/option.{type Option}
import roblox/types.{
  type Animation, type AnimationTrack, type Animator, type Array, type CFrame,
  type ClassToken, type Connection, type ContentId, type Instance,
  type LuauFunction, type Variant, type Yield,
}

/// Class token for narrowing values to `Animator`.
pub fn class() -> ClassToken(Instance(Animator)) {
  types.class_token("Animator")
}

/// Creates a new `Animator` instance.
@external(javascript, "roblox:new", "Animator")
pub fn new() -> Instance(Animator)

/// Reads the `EvaluationThrottled` property of `Animator`.
@external(javascript, "roblox:get", "EvaluationThrottled")
pub fn evaluation_throttled(self: Instance(Animator)) -> Bool

/// Reads the `PreferLodEnabled` property of `Animator`.
@external(javascript, "roblox:get", "PreferLodEnabled")
pub fn prefer_lod_enabled(self: Instance(Animator)) -> Bool

/// Sets the `PreferLodEnabled` property of `Animator`.
@external(javascript, "roblox:set", "PreferLodEnabled")
pub fn set_prefer_lod_enabled(
  self: Instance(Animator),
  value value: Bool,
) -> Nil

/// Reads the `RootMotion` property of `Animator`.
@external(javascript, "roblox:get", "RootMotion")
pub fn root_motion(self: Instance(Animator)) -> CFrame

/// Reads the `RootMotionWeight` property of `Animator`.
@external(javascript, "roblox:get", "RootMotionWeight")
pub fn root_motion_weight(self: Instance(Animator)) -> Float

/// Calls `Animator:ApplyJointVelocities`.
@external(javascript, "roblox:method", "ApplyJointVelocities")
pub fn apply_joint_velocities(
  self: Instance(Animator),
  motors motors: Variant,
) -> Nil

/// Calls `Animator:GetPlayingAnimationTracks`.
@external(javascript, "roblox:method_array", "GetPlayingAnimationTracks")
pub fn get_playing_animation_tracks(self: Instance(Animator)) -> Array(Variant)

/// Calls `Animator:GetTrackByAnimationId`.
@external(javascript, "roblox:method_option", "GetTrackByAnimationId")
pub fn get_track_by_animation_id(
  self: Instance(Animator),
  animation_id animation_id: ContentId,
) -> Option(Instance(AnimationTrack))

/// Calls `Animator:LoadAnimation`.
@external(javascript, "roblox:method_option", "LoadAnimation")
pub fn load_animation(
  self: Instance(Animator),
  animation animation: Instance(Animation),
) -> Option(Instance(AnimationTrack))

/// Calls `Animator:RegisterEvaluationParallelCallback`.
@external(javascript, "roblox:method", "RegisterEvaluationParallelCallback")
pub fn register_evaluation_parallel_callback(
  self: Instance(Animator),
  callback callback: LuauFunction,
) -> Nil

/// Calls `Animator:StepAnimations`.
@external(javascript, "roblox:method", "StepAnimations")
pub fn step_animations(
  self: Instance(Animator),
  delta_time delta_time: Float,
) -> Nil

/// Connects to the `Animator.AnimationPlayed` event.
@external(javascript, "roblox:event_connect", "AnimationPlayed")
pub fn on_animation_played(
  self: Instance(Animator),
  notify: fn(Instance(AnimationTrack)) -> Nil,
) -> Connection

/// Connects once to the `Animator.AnimationPlayed` event.
@external(javascript, "roblox:event_once", "AnimationPlayed")
pub fn once_animation_played(
  self: Instance(Animator),
  notify: fn(Instance(AnimationTrack)) -> Nil,
) -> Connection

/// Yields until `Animator.AnimationPlayed` fires.
@external(javascript, "roblox:event_wait", "AnimationPlayed")
pub fn wait_animation_played(
  self: Instance(Animator),
  yield: Yield,
) -> Instance(AnimationTrack)
