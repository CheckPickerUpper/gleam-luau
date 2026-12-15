import roblox/types.{type ClassToken, type ClusterPacketCache, type Instance}

/// Class token for narrowing values to `ClusterPacketCache`.
pub fn class() -> ClassToken(Instance(ClusterPacketCache)) {
  types.class_token("ClusterPacketCache")
}

/// Returns the `ClusterPacketCache` singleton service.
@external(javascript, "roblox:service", "ClusterPacketCache")
pub fn service() -> Instance(ClusterPacketCache)
