import roblox/types.{type AudioFocusService, type ClassToken, type Instance}

/// Class token for narrowing values to `AudioFocusService`.
pub fn class() -> ClassToken(Instance(AudioFocusService)) {
  types.class_token("AudioFocusService")
}

/// Returns the `AudioFocusService` singleton service.
@external(javascript, "roblox:service", "AudioFocusService")
pub fn service() -> Instance(AudioFocusService)
