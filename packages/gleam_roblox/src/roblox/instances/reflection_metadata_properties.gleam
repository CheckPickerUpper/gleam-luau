import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataProperties,
}

/// Class token for narrowing values to `ReflectionMetadataProperties`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataProperties)) {
  types.class_token("ReflectionMetadataProperties")
}

/// Creates a new `ReflectionMetadataProperties` instance.
@external(javascript, "roblox:new", "ReflectionMetadataProperties")
pub fn new() -> Instance(ReflectionMetadataProperties)
