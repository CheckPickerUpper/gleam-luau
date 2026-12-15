import roblox/types.{type ClassToken, type Instance, type PlatformFriendsService}

/// Class token for narrowing values to `PlatformFriendsService`.
pub fn class() -> ClassToken(Instance(PlatformFriendsService)) {
  types.class_token("PlatformFriendsService")
}

/// Returns the `PlatformFriendsService` singleton service.
@external(javascript, "roblox:service", "PlatformFriendsService")
pub fn service() -> Instance(PlatformFriendsService)
