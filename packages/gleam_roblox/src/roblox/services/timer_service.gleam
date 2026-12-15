import roblox/types.{type ClassToken, type Instance, type TimerService}

/// Class token for narrowing values to `TimerService`.
pub fn class() -> ClassToken(Instance(TimerService)) {
  types.class_token("TimerService")
}

/// Returns the `TimerService` singleton service.
@external(javascript, "roblox:service", "TimerService")
pub fn service() -> Instance(TimerService)
