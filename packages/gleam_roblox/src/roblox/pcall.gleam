import roblox/types.{type Yield}

/// Calls `body` inside Luau `pcall`, returning `Ok(value)` or `Error(message)`.
@external(javascript, "roblox:pcall", "pcall")
pub fn run(body: fn() -> a) -> Result(a, String)

/// Calls a yielding `body` inside Luau `pcall`, returning `Ok(value)` or `Error(message)`.
@external(javascript, "roblox:yield_pcall", "pcall")
pub fn run_yielding(yield: Yield, body: fn(Yield) -> a) -> Result(a, String)
