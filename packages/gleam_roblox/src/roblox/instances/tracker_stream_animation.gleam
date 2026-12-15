import roblox/types.{type ClassToken, type Instance, type TrackerStreamAnimation}

/// Class token for narrowing values to `TrackerStreamAnimation`.
pub fn class() -> ClassToken(Instance(TrackerStreamAnimation)) {
  types.class_token("TrackerStreamAnimation")
}

/// Creates a new `TrackerStreamAnimation` instance.
@external(javascript, "roblox:new", "TrackerStreamAnimation")
pub fn new() -> Instance(TrackerStreamAnimation)
