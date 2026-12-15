import roblox/types.{type ClassToken, type Instance, type NetworkSettings}

/// Class token for narrowing values to `NetworkSettings`.
pub fn class() -> ClassToken(Instance(NetworkSettings)) {
  types.class_token("NetworkSettings")
}

/// Returns the `NetworkSettings` singleton service.
@external(javascript, "roblox:service", "NetworkSettings")
pub fn service() -> Instance(NetworkSettings)

/// Reads the `HttpProxyEnabled` property of `NetworkSettings`.
@external(javascript, "roblox:get", "HttpProxyEnabled")
pub fn http_proxy_enabled(self: Instance(NetworkSettings)) -> Bool

/// Reads the `HttpProxyURL` property of `NetworkSettings`.
@external(javascript, "roblox:get", "HttpProxyURL")
pub fn http_proxy_url(self: Instance(NetworkSettings)) -> String

/// Reads the `IncomingReplicationLag` property of `NetworkSettings`.
@external(javascript, "roblox:get", "IncomingReplicationLag")
pub fn incoming_replication_lag(self: Instance(NetworkSettings)) -> Float

/// Sets the `IncomingReplicationLag` property of `NetworkSettings`.
@external(javascript, "roblox:set", "IncomingReplicationLag")
pub fn set_incoming_replication_lag(
  self: Instance(NetworkSettings),
  value value: Float,
) -> Nil

/// Reads the `PrintJoinSizeBreakdown` property of `NetworkSettings`.
@external(javascript, "roblox:get", "PrintJoinSizeBreakdown")
pub fn print_join_size_breakdown(self: Instance(NetworkSettings)) -> Bool

/// Sets the `PrintJoinSizeBreakdown` property of `NetworkSettings`.
@external(javascript, "roblox:set", "PrintJoinSizeBreakdown")
pub fn set_print_join_size_breakdown(
  self: Instance(NetworkSettings),
  value value: Bool,
) -> Nil

/// Reads the `PrintPhysicsErrors` property of `NetworkSettings`.
@external(javascript, "roblox:get", "PrintPhysicsErrors")
pub fn print_physics_errors(self: Instance(NetworkSettings)) -> Bool

/// Sets the `PrintPhysicsErrors` property of `NetworkSettings`.
@external(javascript, "roblox:set", "PrintPhysicsErrors")
pub fn set_print_physics_errors(
  self: Instance(NetworkSettings),
  value value: Bool,
) -> Nil

/// Reads the `PrintStreamInstanceQuota` property of `NetworkSettings`.
@external(javascript, "roblox:get", "PrintStreamInstanceQuota")
pub fn print_stream_instance_quota(self: Instance(NetworkSettings)) -> Bool

/// Sets the `PrintStreamInstanceQuota` property of `NetworkSettings`.
@external(javascript, "roblox:set", "PrintStreamInstanceQuota")
pub fn set_print_stream_instance_quota(
  self: Instance(NetworkSettings),
  value value: Bool,
) -> Nil

/// Reads the `RandomizeJoinInstanceOrder` property of `NetworkSettings`.
@external(javascript, "roblox:get", "RandomizeJoinInstanceOrder")
pub fn randomize_join_instance_order(self: Instance(NetworkSettings)) -> Bool

/// Sets the `RandomizeJoinInstanceOrder` property of `NetworkSettings`.
@external(javascript, "roblox:set", "RandomizeJoinInstanceOrder")
pub fn set_randomize_join_instance_order(
  self: Instance(NetworkSettings),
  value value: Bool,
) -> Nil

/// Reads the `RenderStreamedRegions` property of `NetworkSettings`.
@external(javascript, "roblox:get", "RenderStreamedRegions")
pub fn render_streamed_regions(self: Instance(NetworkSettings)) -> Bool

/// Sets the `RenderStreamedRegions` property of `NetworkSettings`.
@external(javascript, "roblox:set", "RenderStreamedRegions")
pub fn set_render_streamed_regions(
  self: Instance(NetworkSettings),
  value value: Bool,
) -> Nil

/// Reads the `ShowActiveAnimationAsset` property of `NetworkSettings`.
@external(javascript, "roblox:get", "ShowActiveAnimationAsset")
pub fn show_active_animation_asset(self: Instance(NetworkSettings)) -> Bool

/// Sets the `ShowActiveAnimationAsset` property of `NetworkSettings`.
@external(javascript, "roblox:set", "ShowActiveAnimationAsset")
pub fn set_show_active_animation_asset(
  self: Instance(NetworkSettings),
  value value: Bool,
) -> Nil
