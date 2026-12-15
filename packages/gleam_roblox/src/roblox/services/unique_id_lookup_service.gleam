import roblox/types.{type ClassToken, type Instance, type UniqueIdLookupService}

/// Class token for narrowing values to `UniqueIdLookupService`.
pub fn class() -> ClassToken(Instance(UniqueIdLookupService)) {
  types.class_token("UniqueIdLookupService")
}

/// Returns the `UniqueIdLookupService` singleton service.
@external(javascript, "roblox:service", "UniqueIdLookupService")
pub fn service() -> Instance(UniqueIdLookupService)

/// Calls `UniqueIdLookupService:GetOrCreateUniqueIdRemoteCommand`.
@external(javascript, "roblox:method", "GetOrCreateUniqueIdRemoteCommand")
pub fn get_or_create_unique_id_remote_command(
  self: Instance(UniqueIdLookupService),
  instance instance: Instance(sub_1),
) -> String
