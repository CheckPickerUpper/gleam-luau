import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataClasses,
}

/// Class token for narrowing values to `ReflectionMetadataClasses`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataClasses)) {
  types.class_token("ReflectionMetadataClasses")
}

/// Creates a new `ReflectionMetadataClasses` instance.
@external(javascript, "roblox:new", "ReflectionMetadataClasses")
pub fn new() -> Instance(ReflectionMetadataClasses)
