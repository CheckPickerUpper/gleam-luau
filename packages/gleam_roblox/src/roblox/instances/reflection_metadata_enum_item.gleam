import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataEnumItem,
  type ReflectionMetadataItem,
}

/// Class token for narrowing values to `ReflectionMetadataEnumItem`.
pub fn class() -> ClassToken(
  Instance(ReflectionMetadataItem(ReflectionMetadataEnumItem)),
) {
  types.class_token("ReflectionMetadataEnumItem")
}

/// Creates a new `ReflectionMetadataEnumItem` instance.
@external(javascript, "roblox:new", "ReflectionMetadataEnumItem")
pub fn new() -> Instance(ReflectionMetadataItem(ReflectionMetadataEnumItem))
