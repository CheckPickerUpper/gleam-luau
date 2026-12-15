import roblox/types.{type ClassToken, type Instance, type ReflectionMetadata}

/// Class token for narrowing values to `ReflectionMetadata`.
pub fn class() -> ClassToken(Instance(ReflectionMetadata)) {
  types.class_token("ReflectionMetadata")
}

/// Creates a new `ReflectionMetadata` instance.
@external(javascript, "roblox:new", "ReflectionMetadata")
pub fn new() -> Instance(ReflectionMetadata)
