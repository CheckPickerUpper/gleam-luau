import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataEnum,
  type ReflectionMetadataItem,
}

/// Class token for narrowing values to `ReflectionMetadataEnum`.
pub fn class() -> ClassToken(
  Instance(ReflectionMetadataItem(ReflectionMetadataEnum)),
) {
  types.class_token("ReflectionMetadataEnum")
}

/// Creates a new `ReflectionMetadataEnum` instance.
@external(javascript, "roblox:new", "ReflectionMetadataEnum")
pub fn new() -> Instance(ReflectionMetadataItem(ReflectionMetadataEnum))
