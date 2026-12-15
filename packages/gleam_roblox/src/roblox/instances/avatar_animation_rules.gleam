import roblox/enums/avatar_settings_animation_packs_mode
import roblox/types.{type AvatarAnimationRules, type ClassToken, type Instance}

/// Class token for narrowing values to `AvatarAnimationRules`.
pub fn class() -> ClassToken(Instance(AvatarAnimationRules)) {
  types.class_token("AvatarAnimationRules")
}

/// Creates a new `AvatarAnimationRules` instance.
@external(javascript, "roblox:new", "AvatarAnimationRules")
pub fn new() -> Instance(AvatarAnimationRules)

/// Reads the `AnimationPacksMode` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "AnimationPacksMode")
pub fn animation_packs_mode(
  self: Instance(AvatarAnimationRules),
) -> avatar_settings_animation_packs_mode.AvatarSettingsAnimationPacksMode

/// Sets the `AnimationPacksMode` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "AnimationPacksMode")
pub fn set_animation_packs_mode(
  self: Instance(AvatarAnimationRules),
  value value: avatar_settings_animation_packs_mode.AvatarSettingsAnimationPacksMode,
) -> Nil

/// Reads the `CheerEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "CheerEmoteOverride")
pub fn cheer_emote_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `CheerEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "CheerEmoteOverride")
pub fn set_cheer_emote_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `ClimbAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "ClimbAnimationOverride")
pub fn climb_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `ClimbAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "ClimbAnimationOverride")
pub fn set_climb_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `Dance2EmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "Dance2EmoteOverride")
pub fn dance2_emote_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `Dance2EmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "Dance2EmoteOverride")
pub fn set_dance2_emote_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `Dance3EmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "Dance3EmoteOverride")
pub fn dance3_emote_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `Dance3EmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "Dance3EmoteOverride")
pub fn set_dance3_emote_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `DanceEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "DanceEmoteOverride")
pub fn dance_emote_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `DanceEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "DanceEmoteOverride")
pub fn set_dance_emote_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `FallAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "FallAnimationOverride")
pub fn fall_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `FallAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "FallAnimationOverride")
pub fn set_fall_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `IdleAltAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "IdleAltAnimationOverride")
pub fn idle_alt_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `IdleAltAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "IdleAltAnimationOverride")
pub fn set_idle_alt_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `IdleAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "IdleAnimationOverride")
pub fn idle_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `IdleAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "IdleAnimationOverride")
pub fn set_idle_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `JumpAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "JumpAnimationOverride")
pub fn jump_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `JumpAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "JumpAnimationOverride")
pub fn set_jump_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `LaughEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "LaughEmoteOverride")
pub fn laugh_emote_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `LaughEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "LaughEmoteOverride")
pub fn set_laugh_emote_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `MoodAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "MoodAnimationOverride")
pub fn mood_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `MoodAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "MoodAnimationOverride")
pub fn set_mood_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `PointEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "PointEmoteOverride")
pub fn point_emote_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `PointEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "PointEmoteOverride")
pub fn set_point_emote_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `RunAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "RunAnimationOverride")
pub fn run_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `RunAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "RunAnimationOverride")
pub fn set_run_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `SwimAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "SwimAnimationOverride")
pub fn swim_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `SwimAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "SwimAnimationOverride")
pub fn set_swim_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `SwimIdleAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "SwimIdleAnimationOverride")
pub fn swim_idle_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `SwimIdleAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "SwimIdleAnimationOverride")
pub fn set_swim_idle_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `WalkAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "WalkAnimationOverride")
pub fn walk_animation_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `WalkAnimationOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "WalkAnimationOverride")
pub fn set_walk_animation_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil

/// Reads the `WaveEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:get", "WaveEmoteOverride")
pub fn wave_emote_override(self: Instance(AvatarAnimationRules)) -> Int

/// Sets the `WaveEmoteOverride` property of `AvatarAnimationRules`.
@external(javascript, "roblox:set", "WaveEmoteOverride")
pub fn set_wave_emote_override(
  self: Instance(AvatarAnimationRules),
  value value: Int,
) -> Nil
