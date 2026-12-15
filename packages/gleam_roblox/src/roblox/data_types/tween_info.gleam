import roblox/types.{type TweenInfo}

/// Constructs a `TweenInfo` with duration `time` in seconds.
@external(javascript, "roblox:call:TweenInfo", "new")
pub fn new(time: Float) -> TweenInfo
