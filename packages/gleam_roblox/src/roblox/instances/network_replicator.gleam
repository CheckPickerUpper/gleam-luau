import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type NetworkReplicator, type Unknown,
}

/// Class token for narrowing values to `NetworkReplicator`.
pub fn class() -> ClassToken(Instance(NetworkReplicator)) {
  types.class_token("NetworkReplicator")
}

/// Calls `NetworkReplicator:GetPlayer`.
@external(javascript, "roblox:method_option", "GetPlayer")
pub fn get_player(
  self: Instance(NetworkReplicator),
) -> Option(Instance(Unknown))
