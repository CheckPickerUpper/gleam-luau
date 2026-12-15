import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataItem,
  type ReflectionMetadataMember,
}

/// Class token for narrowing values to `ReflectionMetadataMember`.
pub fn class() -> ClassToken(
  Instance(ReflectionMetadataItem(ReflectionMetadataMember)),
) {
  types.class_token("ReflectionMetadataMember")
}

/// Creates a new `ReflectionMetadataMember` instance.
@external(javascript, "roblox:new", "ReflectionMetadataMember")
pub fn new() -> Instance(ReflectionMetadataItem(ReflectionMetadataMember))
