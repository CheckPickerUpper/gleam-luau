import roblox/types.{type ClassToken, type Instance, type TeleportAsyncResult}

/// Class token for narrowing values to `TeleportAsyncResult`.
pub fn class() -> ClassToken(Instance(TeleportAsyncResult)) {
  types.class_token("TeleportAsyncResult")
}

/// Reads the `PrivateServerId` property of `TeleportAsyncResult`.
@external(javascript, "roblox:get", "PrivateServerId")
pub fn private_server_id(self: Instance(TeleportAsyncResult)) -> String

/// Reads the `ReservedServerAccessCode` property of `TeleportAsyncResult`.
@external(javascript, "roblox:get", "ReservedServerAccessCode")
pub fn reserved_server_access_code(
  self: Instance(TeleportAsyncResult),
) -> String
