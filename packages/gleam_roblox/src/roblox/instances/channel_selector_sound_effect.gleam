import roblox/types.{
  type ChannelSelectorSoundEffect, type ClassToken, type Instance,
  type SoundEffect,
}

/// Class token for narrowing values to `ChannelSelectorSoundEffect`.
pub fn class() -> ClassToken(Instance(SoundEffect(ChannelSelectorSoundEffect))) {
  types.class_token("ChannelSelectorSoundEffect")
}

/// Reads the `Channel` property of `ChannelSelectorSoundEffect`.
@external(javascript, "roblox:get", "Channel")
pub fn channel(self: Instance(SoundEffect(ChannelSelectorSoundEffect))) -> Int

/// Sets the `Channel` property of `ChannelSelectorSoundEffect`.
@external(javascript, "roblox:set", "Channel")
pub fn set_channel(
  self: Instance(SoundEffect(ChannelSelectorSoundEffect)),
  value value: Int,
) -> Nil
