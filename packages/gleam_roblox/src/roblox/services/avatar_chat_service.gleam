import roblox/types.{type AvatarChatService, type ClassToken, type Instance}

/// Class token for narrowing values to `AvatarChatService`.
pub fn class() -> ClassToken(Instance(AvatarChatService)) {
  types.class_token("AvatarChatService")
}

/// Returns the `AvatarChatService` singleton service.
@external(javascript, "roblox:service", "AvatarChatService")
pub fn service() -> Instance(AvatarChatService)
