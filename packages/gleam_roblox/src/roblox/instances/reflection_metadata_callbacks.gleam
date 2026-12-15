import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataCallbacks,
}

/// Class token for narrowing values to `ReflectionMetadataCallbacks`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataCallbacks)) {
  types.class_token("ReflectionMetadataCallbacks")
}

/// Creates a new `ReflectionMetadataCallbacks` instance.
@external(javascript, "roblox:new", "ReflectionMetadataCallbacks")
pub fn new() -> Instance(ReflectionMetadataCallbacks)
