import roblox/types.{type Connection, type Signal, type Yield}

/// Connects a listener to a Roblox signal.
@external(javascript, "roblox:signal_connect", "Connect")
pub fn connect(
  signal: Signal(payload),
  notify: fn(payload) -> Nil,
) -> Connection

/// Connects a single-shot listener to a Roblox signal.
@external(javascript, "roblox:signal_once", "Once")
pub fn once(signal: Signal(payload), notify: fn(payload) -> Nil) -> Connection

/// Yields until the Roblox signal fires and returns its payload.
@external(javascript, "roblox:signal_wait", "Wait")
pub fn wait(signal: Signal(payload), yield: Yield) -> payload
