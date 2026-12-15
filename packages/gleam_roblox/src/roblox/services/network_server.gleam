import roblox/types.{type ClassToken, type Instance, type NetworkServer}

/// Class token for narrowing values to `NetworkServer`.
pub fn class() -> ClassToken(Instance(NetworkServer)) {
  types.class_token("NetworkServer")
}

/// Returns the `NetworkServer` singleton service.
@external(javascript, "roblox:service", "NetworkServer")
pub fn service() -> Instance(NetworkServer)

/// Calls `NetworkServer:EncryptStringForPlayerId`.
@external(javascript, "roblox:method", "EncryptStringForPlayerId")
pub fn encrypt_string_for_player_id(
  self: Instance(NetworkServer),
  to_encrypt to_encrypt: String,
  player_id player_id: Int,
) -> String
