import roblox/types.{type ClassToken, type FriendService, type Instance}

/// Class token for narrowing values to `FriendService`.
pub fn class() -> ClassToken(Instance(FriendService)) {
  types.class_token("FriendService")
}

/// Returns the `FriendService` singleton service.
@external(javascript, "roblox:service", "FriendService")
pub fn service() -> Instance(FriendService)
