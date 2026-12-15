import roblox/types.{type ClassToken, type InputReplayService, type Instance}

/// Class token for narrowing values to `InputReplayService`.
pub fn class() -> ClassToken(Instance(InputReplayService)) {
  types.class_token("InputReplayService")
}

/// Returns the `InputReplayService` singleton service.
@external(javascript, "roblox:service", "InputReplayService")
pub fn service() -> Instance(InputReplayService)
