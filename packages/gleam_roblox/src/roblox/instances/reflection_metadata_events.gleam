import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataEvents,
}

/// Class token for narrowing values to `ReflectionMetadataEvents`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataEvents)) {
  types.class_token("ReflectionMetadataEvents")
}

/// Creates a new `ReflectionMetadataEvents` instance.
@external(javascript, "roblox:new", "ReflectionMetadataEvents")
pub fn new() -> Instance(ReflectionMetadataEvents)
