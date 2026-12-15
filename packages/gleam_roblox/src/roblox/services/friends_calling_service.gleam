import roblox/types.{type ClassToken, type FriendsCallingService, type Instance}

/// Class token for narrowing values to `FriendsCallingService`.
pub fn class() -> ClassToken(Instance(FriendsCallingService)) {
  types.class_token("FriendsCallingService")
}

/// Returns the `FriendsCallingService` singleton service.
@external(javascript, "roblox:service", "FriendsCallingService")
pub fn service() -> Instance(FriendsCallingService)
