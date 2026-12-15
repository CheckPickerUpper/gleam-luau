import roblox/types.{type ClassToken, type Instance, type SoundGroup}

/// Class token for narrowing values to `SoundGroup`.
pub fn class() -> ClassToken(Instance(SoundGroup)) {
  types.class_token("SoundGroup")
}

/// Creates a new `SoundGroup` instance.
@external(javascript, "roblox:new", "SoundGroup")
pub fn new() -> Instance(SoundGroup)

/// Reads the `Volume` property of `SoundGroup`.
@external(javascript, "roblox:get", "Volume")
pub fn volume(self: Instance(SoundGroup)) -> Float

/// Sets the `Volume` property of `SoundGroup`.
@external(javascript, "roblox:set", "Volume")
pub fn set_volume(self: Instance(SoundGroup), value value: Float) -> Nil
