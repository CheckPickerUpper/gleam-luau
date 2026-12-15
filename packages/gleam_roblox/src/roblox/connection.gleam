import roblox/types.{type Connection}

/// Disconnects an active `RBXScriptConnection`.
@external(javascript, "roblox:method", "Disconnect")
pub fn disconnect(connection: Connection) -> Nil

/// Returns whether the connection is still active.
@external(javascript, "roblox:get", "Connected")
pub fn is_connected(connection: Connection) -> Bool
