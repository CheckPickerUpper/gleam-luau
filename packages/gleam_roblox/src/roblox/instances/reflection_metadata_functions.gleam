import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataFunctions,
}

/// Class token for narrowing values to `ReflectionMetadataFunctions`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataFunctions)) {
  types.class_token("ReflectionMetadataFunctions")
}

/// Creates a new `ReflectionMetadataFunctions` instance.
@external(javascript, "roblox:new", "ReflectionMetadataFunctions")
pub fn new() -> Instance(ReflectionMetadataFunctions)
