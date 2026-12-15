import roblox/types.{type ClassToken, type Instance, type StopWatchReporter}

/// Class token for narrowing values to `StopWatchReporter`.
pub fn class() -> ClassToken(Instance(StopWatchReporter)) {
  types.class_token("StopWatchReporter")
}

/// Returns the `StopWatchReporter` singleton service.
@external(javascript, "roblox:service", "StopWatchReporter")
pub fn service() -> Instance(StopWatchReporter)
