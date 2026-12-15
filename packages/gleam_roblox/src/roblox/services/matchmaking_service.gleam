import roblox/types.{
  type ClassToken, type Instance, type MatchmakingService, type Variant,
}

/// Class token for narrowing values to `MatchmakingService`.
pub fn class() -> ClassToken(Instance(MatchmakingService)) {
  types.class_token("MatchmakingService")
}

/// Returns the `MatchmakingService` singleton service.
@external(javascript, "roblox:service", "MatchmakingService")
pub fn service() -> Instance(MatchmakingService)

/// Calls `MatchmakingService:GetServerAttribute`.
@external(javascript, "roblox:method", "GetServerAttribute")
pub fn get_server_attribute(
  self: Instance(MatchmakingService),
  name name: String,
) -> Variant

/// Calls `MatchmakingService:InitializeServerAttributesForStudio`.
@external(javascript, "roblox:method", "InitializeServerAttributesForStudio")
pub fn initialize_server_attributes_for_studio(
  self: Instance(MatchmakingService),
  server_attributes server_attributes: Variant,
) -> Variant

/// Calls `MatchmakingService:SetServerAttribute`.
@external(javascript, "roblox:method", "SetServerAttribute")
pub fn set_server_attribute(
  self: Instance(MatchmakingService),
  name name: String,
  value value: Variant,
) -> Variant
