import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataEnums,
}

/// Class token for narrowing values to `ReflectionMetadataEnums`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataEnums)) {
  types.class_token("ReflectionMetadataEnums")
}

/// Creates a new `ReflectionMetadataEnums` instance.
@external(javascript, "roblox:new", "ReflectionMetadataEnums")
pub fn new() -> Instance(ReflectionMetadataEnums)
